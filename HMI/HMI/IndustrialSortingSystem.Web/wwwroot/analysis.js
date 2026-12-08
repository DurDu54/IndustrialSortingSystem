'use strict';
window.HmiAnalysis = (() => {
  const byId = id => document.getElementById(id);
  const svgNS = 'http://www.w3.org/2000/svg';
  const defaults = ['ProductPresent','HeightLow','HeightHigh','Motor','TrackerState','ProductClass'];
  const selected = new Set(defaults);
  let catalog=[], definitions=new Map(), sensorNodes=new Map(), watchRows=new Map(), latest=null;
  let fresh=false, view='operator', pollMs=100, traceData=null, traceBusy=false, revision=-1;
  let requestGeneration=0, traceAbort=null, initialized=false, lastTraceFetch=0, lastReceived=0;
  const sensorPositions = {
    ProductPresent:{x:214,y:340,lx:26,ly:438,beam:'M214 340H335'},
    HeightLow:{x:214,y:318,lx:26,ly:202,beam:'M214 318H335'},
    HeightHigh:{x:214,y:298,lx:26,ly:121,beam:'M214 298H335'},
    AtPusherA:{x:570,y:392,lx:418,ly:438,beam:'M570 302V382'},
    AtPusherB:{x:810,y:392,lx:726,ly:438,beam:'M810 302V382'},
    ExitSmall:{x:535,y:492,lx:478,ly:586,beam:'M535 492H605'},
    ExitMedium:{x:775,y:492,lx:718,ly:586,beam:'M775 492H845'},
    ExitLarge:{x:1105,y:492,lx:996,ly:586,beam:'M1105 492H1175'},
    PusherAHome:{x:538,y:192,lx:442,ly:108,beam:'M538 192H557'},
    PusherAExtended:{x:605,y:280,lx:442,ly:160,beam:'M592 280H605'},
    PusherBHome:{x:778,y:192,lx:700,ly:108,beam:'M778 192H797'},
    PusherBExtended:{x:845,y:280,lx:700,ly:160,beam:'M832 280H845'}
  };
  function node(tag,attrs={},text){const element=document.createElementNS(svgNS,tag);for(const [k,v] of Object.entries(attrs))element.setAttribute(k,String(v));if(text!==undefined)element.textContent=text;return element;}
  function textElement(tag,text,className){const element=document.createElement(tag);element.textContent=text;if(className)element.className=className;return element;}
  function localTime(value){return value?new Date(value).toLocaleTimeString('tr-TR',{hour12:false,hour:'2-digit',minute:'2-digit',second:'2-digit',fractionalSecondDigits:3}):'—';}
  function format(tag,value){return value===null||value===undefined?'—':tag.dataType==='BOOL'?(value===1?'TRUE / 1':'FALSE / 0'):String(value);}
  function description(tag,value){return value===null||value===undefined?'Okunmadı':tag.states?.[value]??(tag.dataType==='INT'?`Bilinmeyen değer (${value})`:'');}
  function sourceLabel(){return latest?.source==='Bench'?'TEST BELLEĞİ':latest?.source==='Modbus'?'PLC OKUMASI':'VERİ YOK';}
  function showTooltip(tag){
    const box=byId('sensorTooltip');box.replaceChildren(textElement('strong',tag.label),textElement('p',tag.description),textElement('p',`${tag.plcVariable} · ${tag.location} · Coil ${tag.address}`));
    const value=latest?.analysis?.variables.find(v=>v.name===tag.name);
    box.append(textElement('p',`${sourceLabel()}: ${format(tag,value?.value)}${fresh&&value?.fresh?'':' · GÜNCEL DEĞİL'}`));box.hidden=false;
  }
  function makeSensors(){
    const overlay=byId('sensorOverlay');overlay.replaceChildren();
    for(const tag of catalog.filter(t=>t.role==='Sensor')){
      const p=sensorPositions[tag.name];if(!p)continue;
      const group=node('g',{class:'sensor-marker',tabindex:0,role:'img','aria-label':`${tag.label}; ${tag.plcVariable}; ${tag.location}; Modbus coil ${tag.address}`});
      const title=node('title',{},`${tag.description}\n${tag.plcVariable} · ${tag.location} · Modbus coil ${tag.address}`);
      const beam=node('path',{d:p.beam,class:'sensor-beam'});
      const leader=node('path',{d:`M${p.x} ${p.y}L${p.lx+92} ${p.ly-8}`,class:'sensor-leader'});
      const circle=node('circle',{cx:p.x,cy:p.y,r:6,class:'sensor-dot'});
      const label=node('rect',{x:p.lx,y:p.ly-26,width:184,height:44,rx:5,class:'sensor-label-background'});
      const name=node('text',{x:p.lx+9,y:p.ly-9,class:'sensor-name'},tag.label);
      const value=node('text',{x:p.lx+9,y:p.ly+9,class:'sensor-value'},'— / —');
      group.append(title,beam,leader,circle,label,name,value);overlay.append(group);
      group.addEventListener('pointerenter',()=>showTooltip(tag));group.addEventListener('focus',()=>showTooltip(tag));
      group.addEventListener('pointerleave',()=>byId('sensorTooltip').hidden=true);group.addEventListener('blur',()=>byId('sensorTooltip').hidden=true);
      group.addEventListener('keydown',e=>{if(e.key==='Escape')byId('sensorTooltip').hidden=true;});
      sensorNodes.set(tag.name,{group,value});
    }
    const commands=byId('commandOverlay');
    for(const [name,label,x,y,width] of [['Motor','MOTOR KOMUTU',28,510,285],['PusherA','A PİSTON KOMUTLARI',430,52,250],['PusherB','B PİSTON KOMUTLARI',700,52,250]]){
      const g=node('g',{class:'actuator-command',id:'cmd-'+name});g.append(node('rect',{x,y:y-22,width,height:42,rx:6}),node('text',{x:x+10,y:y-5,class:'command-label'},label),node('text',{x:x+10,y:y+12,id:'cmd-value-'+name},'—'));commands.append(g);
    }
  }
  function makeWatch(){
    const body=byId('ioTable');body.replaceChildren();watchRows.clear();
    for(const tag of catalog){
      const tr=document.createElement('tr');tr.dataset.name=tag.name;
      const cells=Array.from({length:7},()=>document.createElement('td'));tr.append(...cells);
      cells[0].append(textElement('strong',tag.label),textElement('small',tag.plcVariable));
      cells[1].append(textElement('span',`${tag.location} · ${tag.dataType}`),textElement('small',`${tag.area==='Coil'?'Coil':'HR'} ${tag.address}`));
      cells[0].title=tag.description;cells[1].title=tag.verified?'Önceki konsol testinde doğrulanmış adres.':'Mevcut PLC kaynağı ve buffer mapping eşlemesi.';
      body.append(tr);watchRows.set(tag.name,{tr,cells});
    }
  }
  function filterWatch(){const q=byId('watchSearch').value.toLocaleLowerCase('tr-TR'),type=byId('watchType').value;for(const tag of catalog){watchRows.get(tag.name).tr.hidden=!(type==='all'||tag.dataType===type||tag.role===type)||!`${tag.name} ${tag.plcVariable} ${tag.label}`.toLocaleLowerCase('tr-TR').includes(q);}}
  function makePicker(){
    const picker=byId('traceSignalPicker');picker.replaceChildren();
    for(const tag of catalog){const label=document.createElement('label'),input=document.createElement('input');input.type='checkbox';input.value=tag.name;input.checked=selected.has(tag.name);input.addEventListener('change',()=>{if(input.checked)selected.add(tag.name);else selected.delete(tag.name);invalidateTrace();});label.dataset.search=`${tag.name} ${tag.plcVariable} ${tag.label}`.toLocaleLowerCase('tr-TR');label.append(input,textElement('span',`${tag.plcVariable} · ${tag.dataType}`));label.title=`${tag.label} · ${tag.location} · ${tag.area} ${tag.address}`;picker.append(label);}
  }
  function initialize(map){
    if(initialized)return;initialized=true;catalog=map.signals??[];definitions=new Map(catalog.map(t=>[t.name,t]));pollMs=map.pollMs??100;
    makeSensors();makeWatch();makePicker();
    byId('pollingNotice').textContent=`Polling hedefi ${pollMs} ms; mevcut PLC task süresi 20 ms. Tek çevrimlik sinyaller ve ara state geçişleri kaçabilir. Yakalanmayan sinyaller üretilmez.`;
    byId('watchSearch').addEventListener('input',filterWatch);byId('watchType').addEventListener('change',filterWatch);
    byId('educationToggle').addEventListener('change',()=>{byId('educationPanel').hidden=!byId('educationToggle').checked;});
    byId('traceWindow').addEventListener('change',invalidateTrace);
    byId('traceSearch').addEventListener('input',()=>{const q=byId('traceSearch').value.toLocaleLowerCase('tr-TR');for(const label of byId('traceSignalPicker').children)label.hidden=!label.dataset.search.includes(q);});
    byId('traceSelectDefaults').addEventListener('click',()=>{selected.clear();defaults.forEach(n=>selected.add(n));makePicker();invalidateTrace();});
    byId('traceSelectNone').addEventListener('click',()=>{selected.clear();makePicker();invalidateTrace();});
    byId('tracePause').addEventListener('click',()=>controlTrace(latest?.analysis?.recording===false?'resume':'pause'));
    byId('traceClear').addEventListener('click',()=>controlTrace('clear'));
    byId('traceExport').addEventListener('click',exportCsv);
    for(const tag of catalog.filter(t=>t.dataType==='INT')){const option=document.createElement('option');option.value=tag.name;option.textContent=tag.plcVariable;byId('benchRegisterName').append(option);}
    byId('benchRegisterApply').addEventListener('click',()=>{const value=Number(byId('benchRegisterValue').value);if(!Number.isInteger(value)||value< -32768||value>32767){toast('INT değeri -32768…32767 aralığında olmalı.',true);return;}post('/api/bench/register',{name:byId('benchRegisterName').value,value});});
    invalidateTrace();
  }
  function update(next,isFresh){
    if(!next)return;if(next!==latest)lastReceived=Date.now();latest=next;fresh=isFresh;
    if(!initialized)return;
    const observed=new Map((next.analysis?.variables??[]).map(v=>[v.name,v]));
    document.querySelector('.machine-card').classList.toggle('data-stale',!fresh);
    byId('watchQuality').textContent=fresh?`${sourceLabel()} · ${localTime(next.lastSuccessfulRead)}`:'GÜNCEL DEĞİL · değerler son gözlemdir';
    const active=[];
    for(const [name,parts] of sensorNodes){const value=observed.get(name),valid=fresh&&value?.fresh;
      parts.group.classList.toggle('sensor-active',valid&&value.value===1);parts.group.classList.toggle('sensor-stale',!valid);
      parts.value.textContent=value?.value===null||value?.value===undefined?'— / —':`${valid?'':'SON '}${format(definitions.get(name),value.value)}`;
      if(valid&&value.value===1&&!name.includes('Home')&&!name.includes('Extended'))active.push(definitions.get(name).label);
    }
    byId('detectedBy').textContent=!fresh?'Sensör algılama bilgisi güncel değil.':active.length?`PLC'de ürün algılayan sensörler: ${active.join(' · ')}${Object.keys(next.simulation.overrides).length?' · Sensör zorlaması etkin; fiziksel ürün kanıtı değildir.':''}`:'PLC okumasında ürün algılayan sensör aktif değil.';
    byId('productBox').classList.toggle('detected-product',fresh&&active.length>0);
    const o=next.plc?.outputs??{};
    for(const name of ['Motor','PusherA','PusherB']){
      const content=name==='Motor'?(o.Motor?'TRUE / 1':'FALSE / 0'):`İLERİ ${o[name+'Extend']?'1':'0'} · GERİ ${o[name+'Retract']?'1':'0'}`;
      byId('cmd-value-'+name).textContent=next.plc?`${fresh?'':'SON '}${content}`:'—';byId('cmd-'+name).classList.toggle('command-active',fresh&&(name==='Motor'?o.Motor:o[name+'Extend']||o[name+'Retract']));
    }
    for(const tag of catalog){const v=observed.get(tag.name),row=watchRows.get(tag.name),valid=fresh&&v?.fresh;
      row.tr.classList.toggle('stale-row',!valid);row.cells[2].replaceChildren(textElement('strong',`${valid?'':v?.value!==null&&v?.value!==undefined?'SON ':''}${format(tag,v?.value)}`),textElement('small',description(tag,v?.value)));
      row.cells[2].classList.toggle('value-active',valid&&tag.dataType==='BOOL'&&v.value===1);
      row.cells[3].textContent=format(tag,v?.previousValue);
      row.cells[4].replaceChildren(textElement('span',localTime(v?.lastChangeObservedAt)),textElement('small',v?.lastObservedAt?(v.continuous?'Gözlem zamanı':'İlk / kesinti sonrası gözlem'):'Henüz okunmadı'));
      row.cells[5].textContent=localTime(v?.lastObservedAt);
      if(tag.role==='Sensor'){
        const written=next.sensorWrite?.values?.[tag.name];const writtenAt=next.sensorWrite?.writtenAt;
        const writeFresh=fresh&&next.simulation.enabled&&!next.simulation.requiresRecovery&&writtenAt&&Date.now()-new Date(writtenAt).getTime()<2000;
        row.cells[6].replaceChildren(textElement('strong',written===undefined?'Yazılmadı':`${writeFresh?'':'SON '}${written?'TRUE / 1':'FALSE / 0'}`),textElement('small',localTime(writtenAt)));
        row.cells[6].classList.toggle('value-mismatch',valid&&written!==undefined&&Number(written)!==v.value);
        row.cells[6].title=`Yazma onayı; PLC okumasından bağımsız. Model hedefi: ${next.simulation.sensors[tag.name]?'TRUE / 1':'FALSE / 0'}`;
      }else row.cells[6].textContent='—';
    }
    byId('educationSource').textContent=next.source==='Bench'?'TEST BELLEĞİNDEN GÖZLENEN AŞAMA':"PLC'DEN GÖZLENEN AŞAMA";
    renderEducation(next.analysis?.education);
    const recording=next.analysis?.recording!==false;byId('tracePause').textContent=recording?'Kaydı duraklat':'Kayda devam et';
    byId('recordingBadge').textContent=recording?(fresh?'KAYIT AÇIK':'KAYIT AÇIK · VERİ YOK'):'KAYIT DURAKLATILDI';byId('recordingBadge').className='badge '+(recording&&fresh?'good':'warning');
    byId('benchRegisterApply').disabled=!fresh||next.source!=='Bench';
    if(!fresh){byId('connection').textContent=next.connected?'Durum güncel değil':'Bağlı değil';byId('machineBadge').textContent='GÜNCEL VERİ YOK';byId('machineBadge').className='badge warning';byId('mode').textContent=next.plc?'Son: '+(next.plc.inputs.Auto?'Otomatik':'Manuel'):'—';byId('motor').textContent=next.plc?'Son: '+(o.Motor?'Çalışıyor':'Duruyor'):'—';byId('autoRun').textContent='Güncel PLC durumu bilinmiyor';for(const b of document.querySelectorAll('#signals b')){b.classList.remove('on');b.textContent='ESKİ / YOK';}}
    const newRevision=next.analysis?.traceRevision??0;if(newRevision!==revision){revision=newRevision;if(view==='trace'&&Date.now()-lastTraceFetch>=1000)refreshTrace();}
  }
  function renderEducation(education){
    byId('educationStage').textContent=fresh?(education?.stage??'Aşama bilinmiyor'):'Güncel PLC verisi yok';
    byId('educationWaiting').textContent=fresh?(education?.waitingFor??'Yeni örnek bekleniyor.'):'Eski değerlerden makinenin şu anki kararı veya beklediği koşul çıkarılmaz.';
    byId('educationStates').replaceChildren();byId('educationSensors').textContent='';byId('educationEvidence').replaceChildren();if(!fresh||!education)return;
    for(const [label,value] of [['Sınıflandırma',education.classification],['Tracker',education.tracker],['Piston A',education.pusherA],['Piston B',education.pusherB]])byId('educationStates').append(textElement('dt',label),textElement('dd',value));
    byId('educationSensors').textContent=education.activeSensors.length?'Aktif sensörler: '+education.activeSensors.join(' · '):'Aktif sensör gözlenmedi.';
    for(const message of education.evidence)byId('educationEvidence').append(textElement('li',message));
  }
  function query(){return new URLSearchParams({seconds:byId('traceWindow').value,names:[...selected].join(',')}).toString();}
  function invalidateTrace(){requestGeneration++;traceAbort?.abort();traceBusy=false;traceData=null;byId('traceSelectionCount').textContent=`(${selected.size})`;byId('traceExport').disabled=!selected.size;byId('traceEvents').replaceChildren();byId('traceEventCount').textContent='0 olay';renderChart();if(view==='trace')refreshTrace();}
  async function refreshTrace(){
    if(traceBusy||!selected.size||view!=='trace')return;traceBusy=true;lastTraceFetch=Date.now();const generation=requestGeneration;const abort=new AbortController();traceAbort=abort;
    try{const r=await fetch('/api/trace?'+query(),{signal:abort.signal,cache:'no-store'});if(!r.ok){const error=await r.json();throw new Error(error.title??'Kayıt okunamadı.');}const data=await r.json();if(generation!==requestGeneration)return;traceData=data;renderChart();renderEvents();}
    catch(e){if(e.name!=='AbortError')byId('traceStatus').textContent='Kayıt yüklenemedi: '+e.message;}
    finally{if(generation===requestGeneration)traceBusy=false;}
  }
  function renderChart(){
    const chart=byId('traceChart');chart.replaceChildren();
    if(!traceData||!selected.size){chart.setAttribute('viewBox','0 0 1000 140');chart.append(node('text',{x:30,y:70,class:'trace-empty'},selected.size?'Kayıt örnekleri bekleniyor.':'Grafik için en az bir değişken seçin.'));return;}
    const {signals,samples}=traceData,start=Date.parse(traceData.start),end=Date.parse(traceData.end);
    const laneHeight=98,height=signals.length*laneHeight+65,left=190,right=975;
    chart.setAttribute('viewBox',`0 0 1000 ${height}`);chart.setAttribute('aria-label',`${signals.length} PLC sinyali. ${samples.length} örnek. Kaynak ${traceData.source}.`);
    const x=t=>left+(t-start)/(end-start)*(right-left);
    for(let tick=0;tick<=5;tick++){const t=start+(end-start)*tick/5,xx=x(t);chart.append(node('line',{x1:xx,x2:xx,y1:30,y2:height-28,class:'trace-grid'}));chart.append(node('text',{x:xx,y:height-8,'text-anchor':tick===5?'end':tick===0?'start':'middle',class:'trace-axis'},new Date(t).toLocaleTimeString('tr-TR',{hour12:false})));}
    signals.forEach((tag,index)=>{
      const top=35+index*laneHeight,bottom=top+58;
      const valid=samples.map(s=>s.values[index]).filter(v=>v!==null&&v!==undefined);
      const min=tag.dataType==='BOOL'?0:valid.length?Math.min(...valid):0,max=tag.dataType==='BOOL'?1:valid.length?Math.max(...valid):1;
      const y=v=>min===max?top+29:bottom-(v-min)/(max-min)*58;
      chart.append(node('text',{x:12,y:top+15,class:'trace-name'},tag.plcVariable),node('text',{x:12,y:top+36,class:'trace-meta'},`${tag.dataType} · ${tag.location}`),node('line',{x1:left,x2:right,y1:bottom,y2:bottom,class:'trace-baseline'}));
      chart.append(node('text',{x:left-12,y:top+5,'text-anchor':'end',class:'trace-axis'},String(max)),node('text',{x:left-12,y:bottom+4,'text-anchor':'end',class:'trace-axis'},String(min)));
      const parts=TraceGeometry.segments(samples,index,Math.max(pollMs*3,350));
      for(const points of parts){chart.append(node('path',{d:TraceGeometry.stepPath(points,x,y),class:tag.dataType==='BOOL'?'trace-digital':'trace-numeric'}));
        // Actual observed samples only; no marker at an invented edge or extrapolated tail.
        for(let i=0;i<points.length;i++){if(i>0&&i<points.length-1&&points[i].value===points[i-1].value)continue;const point=points[i],marker=node('circle',{cx:x(point.time),cy:y(point.value),r:2.5,class:tag.dataType==='BOOL'?'trace-point-bool':'trace-point-int'});marker.append(node('title',{},`${tag.plcVariable}: ${format(tag,point.value)} · ${localTime(point.time)}`));chart.append(marker);}
      }
    });
    byId('traceStatus').textContent=`${traceData.source==='Bench'?'TEST BELLEĞİ':traceData.source==='Modbus'?'PLC':'ÇEVRİMDIŞI'} · ${samples.length} örnek · ${localTime(traceData.start)}–${localTime(traceData.end)}${traceData.recording?'':' · Sabitlenmiş duraklama penceresi'}${traceData.droppedEvents?' · Olay kapasitesi aşıldı: '+traceData.droppedEvents+' eski olay çıkarıldı.':''}${!fresh?' · Canlı PLC verisi yok; grafik geçmiş kayıttır.':''}`;
  }
  function renderEvents(){const events=traceData.events;byId('traceEventCount').textContent=`${events.length} olay${events.length>500?' · son 500 gösteriliyor':''}`;const body=byId('traceEvents');body.replaceChildren();for(const event of events.slice(-500).reverse()){
    const tr=document.createElement('tr'),tag=definitions.get(event.name),kind={change:'Değişim gözlendi',baseline:'İlk gözlem',reobserved:'Kesinti sonrası gözlem',gap:'Kayıt boşluğu',pause:'Duraklatıldı',resume:'Devam edildi'}[event.kind]??event.kind;
    for(const value of [localTime(event.timestamp),tag?.plcVariable??'Kayıt',tag?`${format(tag,event.previousValue)} → ${format(tag,event.value)}`:'—',`${kind} · ${event.message}`])tr.append(textElement('td',value));body.append(tr);
  }}
  async function controlTrace(action){
    for(const id of ['tracePause','traceClear'])byId(id).disabled=true;
    try{const r=await fetch('/api/trace/'+action,{method:'POST',headers:{'X-HMI-Client':'local-hmi'}});const data=await r.json();if(!r.ok)throw new Error(data.title??'Kayıt işlemi başarısız.');toast(data.message);invalidateTrace();}
    catch(e){toast(e.message,true);}finally{for(const id of ['tracePause','traceClear'])byId(id).disabled=false;}
  }
  async function exportCsv(){
    if(!selected.size)return;byId('traceExport').disabled=true;
    try{const r=await fetch('/api/trace/csv?'+query());if(!r.ok)throw new Error('CSV hazırlanamadı.');const url=URL.createObjectURL(await r.blob()),a=document.createElement('a');a.href=url;a.download='plc-signal-trace.csv';document.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(url),1000);}
    catch(e){toast(e.message,true);}finally{byId('traceExport').disabled=!selected.size;}
  }
  function viewChanged(next){view=next;const analysisView=view==='trace'||view==='diagnostics';document.querySelector('.workspace').classList.toggle('analysis-view',analysisView);document.querySelector('.machine-card').hidden=analysisView;if(view==='trace')refreshTrace();}
  setInterval(()=>{if(latest&&Date.now()-lastReceived>=2000&&fresh)update(latest,false);if(view==='trace')refreshTrace();},1000);
  return {initialize,update,viewChanged};
})();
