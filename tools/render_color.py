#!/usr/bin/env python3
"""Render 4bpp 'maps' resources from Gauntlet (Color) with its CLUT 1000. Usage: render_color.py maps.bin width_px height_px out.png [clut]"""
import sys, struct, numpy as np
from PIL import Image
def clut(path):
    d=path if isinstance(path,(bytes,bytearray)) else open(path,'rb').read(); pal=np.zeros((16,3),np.uint8)
    for i in range(len(d)//8):
        v,r,g,b=struct.unpack('>HHHH',d[i*8:i*8+8]); pal[v&15]=(r>>8,g>>8,b>>8)
    return pal
def render(path,w,h,out,clutpath,per=16,scale=2):
    pal=clut(clutpath); d=np.frombuffer(open(path,'rb').read(),np.uint8)
    px=np.stack([d>>4,d&15],1).reshape(-1)
    n=len(px)//(w*h); frames=px[:n*w*h].reshape(n,h,w)
    rows=[]
    for i in range(0,n,per):
        blk=list(frames[i:i+per])+[np.full((h,w),255,np.uint8)]*(per-len(frames[i:i+per]))
        rows.append(np.concatenate([np.pad(b,1,constant_values=255) for b in blk],1))
    idx=np.concatenate(rows,0)
    rgb=np.where(idx[...,None]==255,np.array([128,128,128],np.uint8),pal[np.minimum(idx,15)])
    Image.fromarray(rgb.astype(np.uint8)).resize((rgb.shape[1]*scale,rgb.shape[0]*scale),Image.NEAREST).save(out)
if __name__=='__main__':
    a=sys.argv; render(a[1],int(a[2]),int(a[3]),a[4],a[5] if len(a)>5 else 'resources/d2_Gauntlet_(Color)/CLUT_1000.bin')
