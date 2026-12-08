/* Pure trace geometry. No interpolation, no invented samples, no transport. */
(function(root){
 'use strict';
 function segments(samples,index,maxGapMs){
   const result=[];let current=[],previous=null;
   for(const sample of samples){
     const value=sample.values[index],timestamp=Date.parse(sample.timestamp);
     if(value===null||value===undefined||!Number.isFinite(value)||!Number.isFinite(timestamp)){if(current.length)result.push(current);current=[];previous=null;continue;}
     if(previous&&(sample.segment!==previous.segment||timestamp-Date.parse(previous.timestamp)>maxGapMs)){
       if(current.length)result.push(current);current=[];
     }
     current.push({time:timestamp,value});previous=sample;
   }
   if(current.length)result.push(current);return result;
 }
 function stepPath(points,x,y){return points.map((p,i)=>i===0?`M${x(p.time)} ${y(p.value)}`:`H${x(p.time)}V${y(p.value)}`).join(' ');}
 const api={segments,stepPath};root.TraceGeometry=api;
 if(typeof module!=='undefined'&&module.exports)module.exports=api;
})(globalThis);
