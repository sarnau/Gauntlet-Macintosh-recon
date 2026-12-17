import sys, numpy as np
from PIL import Image
def bw(path, rowbytes, out, scale=2, colsplit=None):
    d=np.frombuffer(open(path,'rb').read(),np.uint8)
    rows=len(d)//rowbytes
    bits=np.unpackbits(d[:rows*rowbytes]).reshape(rows,rowbytes*8)
    img=(1-bits)*255
    if colsplit:  # tile rows into columns of colsplit rows
        n=rows//colsplit; img=img[:n*colsplit].reshape(n,colsplit,-1)
        per=16; cols=[]
        for i in range(0,n,per):
            blk=img[i:i+per]
            if len(blk)<per: blk=np.concatenate([blk,np.full((per-len(blk),)+blk.shape[1:],128,np.uint8)])
            cols.append(np.concatenate([np.pad(b,((1,1),(1,1)),constant_values=128) for b in blk],axis=1))
        img=np.concatenate(cols,axis=0)
    Image.fromarray(img.astype(np.uint8)).resize((img.shape[1]*scale,img.shape[0]*scale),Image.NEAREST).save(out)
if __name__=='__main__':
    bw(sys.argv[1],int(sys.argv[2]),sys.argv[3],colsplit=int(sys.argv[4]) if len(sys.argv)>4 else None)
