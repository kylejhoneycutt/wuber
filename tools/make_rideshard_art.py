"""Draws the five pictures with Rideshard's name or logo: badge, crest, header, wordmark, eats_sign (NOTICE).

    python tools/make_rideshard_art.py [<folder>]     default: Rideshard/Media

They replace Wuber's logo art, which its author did not license for other addons. Needs Pillow."""
from PIL import Image, ImageDraw, ImageFont, ImageFilter
import sys,os
R = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'Rideshard', 'Media') + '/'
OUT = sys.argv[1] if len(sys.argv) > 1 else R; os.makedirs(OUT,exist_ok=True)
F=R+'fonts/Inter-Bold.ttf'
def font(n): return ImageFont.truetype(F,n)
def shard(size):
    """a soul shard: a cut violet crystal in a gold line"""
    k=4; s=size*k; im=Image.new('RGBA',(s,s),(0,0,0,0)); d=ImageDraw.Draw(im)
    P=lambda x,y:(x*s,y*s)
    top,l1,l2,bot,r2,r1=P(.52,.03),P(.27,.27),P(.24,.66),P(.47,.97),P(.75,.70),P(.74,.24)
    m1,m2=P(.46,.33),P(.50,.68)
    for poly,c in (([top,l1,m1],(226,196,255)),([top,m1,r1],(176,110,250)),([l1,l2,m2,m1],(150,84,236)),([m1,m2,r2,r1],(108,48,196)),([l2,bot,m2],(92,36,170)),([m2,bot,r2],(66,22,130))):
        d.polygon(poly,fill=c+(255,))
    d.line([top,l1,l2,bot,r2,r1,top],fill=(255,214,120,255),width=int(s*.018),joint='curve')
    d.line([m1,m2],fill=(236,214,255,200),width=int(s*.008))
    return im.resize((size,size),Image.LANCZOS)
def text(t,size,top=(255,236,170),low=(214,148,40),edge=6):
    f=font(size); x0,y0,x1,y1=f.getbbox(t); p=edge+6; w,h=x1-x0+2*p,y1-y0+2*p
    m=Image.new('L',(w,h)); ImageDraw.Draw(m).text((p-x0,p-y0),t,font=f,fill=255)
    e=Image.new('L',(w,h)); ImageDraw.Draw(e).text((p-x0,p-y0),t,font=f,fill=255,stroke_width=edge,stroke_fill=255)
    g=Image.new('RGBA',(1,h)); 
    for y in range(h):
        q=y/(h-1); g.putpixel((0,y),tuple(int(a+(b-a)*q) for a,b in zip(top,low))+(255,))
    o=Image.new('RGBA',(w,h),(0,0,0,0)); o.paste((28,12,48,255),(0,0),e); o.paste(g.resize((w,h)),(0,0),m); return o
def over(b,i,cx,cy): b.alpha_composite(i,(int(cx-i.width/2),int(cy-i.height/2)))
def scene(w,h,cx,cy,r):
    b=Image.new('RGBA',(w,h))
    for y in range(h):
        q=y/(h-1); ImageDraw.Draw(b).line([(0,y),(w,y)],fill=(int(26-14*q),int(16-8*q),int(48-22*q),255))
    g=Image.new('RGBA',(w,h),(0,0,0,0)); ImageDraw.Draw(g).ellipse([cx-r*1.1,cy-r*1.1,cx+r*1.1,cy+r*1.1],fill=(130,60,220,150)); b.alpha_composite(g.filter(ImageFilter.GaussianBlur(r*.35)))
    p=Image.open(R+'portal_still.tga').convert('RGBA').resize((int(2*r),int(2*r)),Image.LANCZOS); over(b,p,cx,cy); return b
def rounded(i,rad):
    m=Image.new('L',(i.width*4,i.height*4)); ImageDraw.Draw(m).rounded_rectangle([0,0,m.width-1,m.height-1],rad*4,fill=255); i.putalpha(m.resize(i.size,Image.LANCZOS)); return i
b=scene(512,512,256,205,190); over(b,shard(270),256,200); over(b,text('RIDESHARD',72),256,410); over(b,text('SUMMONS',30,(226,196,255),(176,110,250),4),256,466); rounded(b,64)
c=scene(256,256,128,128,130); over(c,shard(220),128,128); m=Image.new('L',(1024,1024)); ImageDraw.Draw(m).ellipse([4,4,1019,1019],fill=255); c.putalpha(m.resize((256,256),Image.LANCZOS)); c=c.resize((128,128),Image.LANCZOS)
h=scene(1024,512,512,190,180); over(h,shard(250),512,185); over(h,text('RIDESHARD',84),512,390); over(h,text('SUMMONS',34,(226,196,255),(176,110,250),4),512,458)
f=font(48); wm=Image.new('L',(256,64)); x0,y0,x1,y1=f.getbbox('Rideshard')
while x1-x0>250: f=font(f.size-1); x0,y0,x1,y1=f.getbbox('Rideshard')
ImageDraw.Draw(wm).text((2-x0,(64-(y1-y0))/2-y0),'Rideshard',font=f,fill=255); word=Image.new('RGBA',(256,64),(255,255,255,0)); word.putalpha(wm)
e=Image.new('RGBA',(512,256),(0,0,0,0)); d=ImageDraw.Draw(e); d.rounded_rectangle([14,30,497,225],34,fill=(34,20,58,255),outline=(226,164,60,255),width=8)
over(e,text('RIDESHARD',70),256,104); over(e,text('EATS',46,(226,196,255),(176,110,250),5),256,178); e=e.resize((256,128),Image.LANCZOS)
for n,i in (('badge',b),('crest',c),('header',h),('wordmark',word),('eats_sign',e)):
    o=Image.open(R+n+'.tga'); assert o.size==i.size,(n,o.size,i.size); print(n,o.size,o.mode)
    if o.mode=='RGB': i=i.convert('RGB')
    i.save(OUT+'/'+n+'.tga', **({} if n in ('crest', 'eats_sign') else {'compression': 'tga_rle'})) # (these two are read uncompressed)
    if n in ('crest', 'eats_sign'):
        raw = open(OUT + '/' + n + '.tga', 'rb').read()
        open(OUT + '/' + n + '.tga', 'wb').write(raw[:18 + i.width * i.height * 4]) # (no footer: header and pixels alone)
