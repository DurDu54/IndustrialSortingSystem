const test=require('node:test');
const assert=require('node:assert/strict');
const {segments,stepPath}=require('../IndustrialSortingSystem.Web/wwwroot/trace-core.js');
const sample=(time,value,segment=0)=>({timestamp:new Date(time).toISOString(),values:[value],segment});
test('digital transitions are steps at observation times, never ramps',()=>{
 const parts=segments([sample(0,0),sample(100,1),sample(200,0)],0,350);
 assert.equal(stepPath(parts[0],x=>x,y=>y),'M0 0 H100V1 H200V0');
});
test('disconnect and null registers leave gaps',()=>{
 const parts=segments([sample(0,1),sample(100,null),sample(200,1)],0,350);
 assert.equal(parts.length,2);assert.equal(parts[0].length,1);
});
test('pause/resume segments cannot be connected even at equal values',()=>{
 assert.equal(segments([sample(0,1),sample(100,1,1)],0,350).length,2);
});
test('long delay is not plotted as continuously measured signal',()=>{
 assert.equal(segments([sample(0,0),sample(2000,0)],0,350).length,2);
});
test('signed INT samples are preserved and no unobserved pulse is created',()=>{
 const parts=segments([sample(0,-1),sample(100,-1)],0,350);
 assert.deepEqual(parts[0].map(p=>p.value),[-1,-1]);assert.equal(parts[0].at(-1).time,100);
});
