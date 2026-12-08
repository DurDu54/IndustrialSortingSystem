"""Read-only FC01 probe; never writes coils or claims semantic mapping validation."""
import argparse,json,socket,struct
p=argparse.ArgumentParser();p.add_argument('--host',default='127.0.0.1');p.add_argument('--port',type=int,default=502);p.add_argument('--unit',type=int,default=1);a=p.parse_args()
def exact(s,n):
    data=b''
    while len(data)<n:
        part=s.recv(n-len(data))
        if not part: raise RuntimeError('Eksik Modbus yanıtı')
        data+=part
    return data
with socket.create_connection((a.host,a.port),timeout=2) as s:
    for transaction,address,count in [(1,0,35),(2,8192,20)]:
        s.sendall(struct.pack('>HHHBBHH',transaction,0,6,a.unit,1,address,count))
        tid,protocol,length,unit=struct.unpack('>HHHB',exact(s,7))
        if tid!=transaction or protocol!=0 or unit!=a.unit or not 2<=length<=254: raise RuntimeError('Geçersiz MBAP yanıtı')
        body=exact(s,length-1)
        if body[0]!=1: raise RuntimeError('Modbus exception: '+body.hex())
        if body[1]!=(count+7)//8 or len(body)!=2+body[1]: raise RuntimeError('Geçersiz coil yanıtı')
        print(json.dumps({'start':address,'count':count,'values':{address+i:bool(body[2+i//8]&(1<<(i%8))) for i in range(count)}}))
