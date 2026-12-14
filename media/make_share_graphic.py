#!/usr/bin/env python3
"""Generate the X share image from exact colored-word arithmetic (matplotlib required)."""
from itertools import product
from pathlib import Path
import numpy as np
import matplotlib.pyplot as plt
from matplotlib.patches import Polygon

ROOT = Path(__file__).resolve().parent
BG = '#f7f8fa'
INK = '#162332'
MUTED = '#546374'
PALETTE = {1:'#087e72', 2:'#ba6a16', 3:'#7654bb'}
UNITS = [(1,0),(0,1),(-1,-1)]

def xy(a,b):
    return (a-b/2, b*np.sqrt(3)/2)

def data(word):
    positions = [i for i,x in enumerate(word) if x=='1']
    s = len(positions)
    h = [3**(s-1-i)*2**j for i,j in enumerate(positions)]
    D = 2**len(word)-3**s
    H = sum(h)
    points = []
    for colors in product(range(3),repeat=s):
        a = sum(w*UNITS[c][0] for w,c in zip(h,colors))
        b = sum(w*UNITS[c][1] for w,c in zip(h,colors))
        if a%D==0 and b%D==0:
            points.append((xy(a//D,b//D),len(set(colors))))
    return H,D,points

def panel(ax,word,title):
    H,D,points = data(word)
    R=abs(H/D)
    vertices=np.array([xy(H/D*a,H/D*b) for a,b in UNITS])
    ax.set_facecolor(BG)
    ax.add_patch(Polygon(vertices,closed=True,facecolor='#e8edf3',edgecolor='#718096',lw=2,zorder=1))
    lo=int(np.ceil(R*1.3))
    grid=np.array([xy(a,b) for a in range(-lo,lo+1) for b in range(-lo,lo+1) if a*a-a*b+b*b<=R*R*1.12])
    ax.scatter(grid[:,0],grid[:,1],s=3 if R>10 else 8,color='#9cabb8',alpha=.20,zorder=2,linewidths=0)
    for n in range(1,4):
        q=np.array([p for p,c in points if c==n])
        if len(q): ax.scatter(q[:,0],q[:,1],s=105 if n==1 else 72,color=PALETTE[n],edgecolors='white',linewidths=1.3,zorder=4)
    if H%D:
        ax.scatter(vertices[:,0],vertices[:,1],s=92,facecolors=BG,edgecolors='#718096',linewidths=2,zorder=5)
    ax.set_aspect('equal')
    ax.set_xlim(-1.16*R,1.16*R);ax.set_ylim(-1.02*R,1.02*R)
    ax.axis('off')
    ax.set_title(title+'  |  '+word,loc='center',color=INK,fontsize=17,fontweight='bold',pad=6)
    return H,D,points

fig=plt.figure(figsize=(16,9),dpi=120,facecolor=BG)
fig.text(.055,.932,'COLLATZ  /  EISENSTEIN INTEGERS',fontsize=13,fontweight='bold',color=MUTED)
fig.text(.055,.856,'What if Collatz had three correction colors?',fontsize=32,fontweight='bold',color=INK)
fig.text(.055,.804,'A fixed parity word generates a triangle of rational periodic candidates.',fontsize=17,color=MUTED)
ax1=fig.add_axes([.06,.245,.415,.505]);ax2=fig.add_axes([.525,.245,.415,.505]);
panel(ax1,'110','Boundary cycles')
panel(ax2,'11101010','Interior cycles')
fig.text(.2675,.225,'D = −1  •  3 vertices + 6 edge points',ha='center',fontsize=15,color=INK,fontweight='bold')
fig.text(.7325,.225,'D = 13  •  6 interior points, no boundary points',ha='center',fontsize=15,color=INK,fontweight='bold')
for x,n,label in [(.065,1,'One color / scalar'),(.36,2,'Two colors / projects to scalar'),(.69,3,'Three colors / interior')]:
    fig.text(x,.134,'●',color=PALETTE[n],fontsize=20,va='center')
    fig.text(x+.022,.134,label,color=INK,fontsize=14,va='center')
fig.add_artist(plt.Line2D([.055,.945],[.085,.085],transform=fig.transFigure,color='#c7d0db',linewidth=1))
fig.text(.055,.047,'Exact examples • Open circles are nonintegral vertices • Panel scales differ',fontsize=12,color=MUTED)
fig.text(.945,.047,'Working manuscript • Not a proof of Collatz',fontsize=12,color=MUTED,ha='right')
fig.savefig(ROOT/'carry-triangles.png',dpi=120,facecolor=BG)
