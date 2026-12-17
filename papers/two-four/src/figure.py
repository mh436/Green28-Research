"""Recreate the vector illustration with ReportLab 4 (optional)."""
from reportlab.pdfgen.canvas import Canvas
from reportlab.lib.colors import HexColor
from pathlib import Path

from reportlab.pdfbase import pdfmetrics
from reportlab.pdfbase.ttfonts import TTFont
import reportlab
for name, face in [("Body", "Vera"), ("Bold", "VeraBd"), ("It", "VeraIt")]:
    path = Path(reportlab.__file__).parent / "fonts" / (face + ".ttf")
    pdfmetrics.registerFont(TTFont(name, str(path)))
W, H = 430, 119
pdf = Canvas(str(Path(__file__).with_name("shift.pdf")), pagesize=(W, H), invariant=1)
pdf.setTitle("Shifting one label in a contributing pair")
pdf.setAuthor("Green28 Research")
ink, green, grey = "#142E46", "#00645D", "#526775"

def draw(x, y, txt, size=10, font="Body", color=ink):
    pdf.setFont(font, size)
    pdf.setFillColor(HexColor(color))
    pdf.drawCentredString(x, y, txt)

def line(x0, y0, x1, y1, color, thick=0.7):
    pdf.setStrokeColor(HexColor(color))
    pdf.setLineWidth(thick)
    pdf.line(x0, y0, x1, y1)

def entry(x, y, letter, index, color):
    pdf.setFillColor(HexColor("#E2F2ED" if color == green else "#EFF3F6"))
    pdf.roundRect(x-26, y-10, 52, 23, 3, fill=1, stroke=0)
    # Space the index according to its length.
    dx = 4 if len(index) < 2 else 8
    draw(x-dx, y-2, letter, 13, "It", color)
    draw(x+5, y-5, index, 9.4, "It", color)

for off, title, left in [(0,"Case 1     i < 2p",True),(222,"Case 2     i "+chr(8805)+" 2p",False)]:
    draw(off+104,103,title,9.6,"Bold",ink)
    line(off+6,95,off+202,95,"#A8C3C3")
    draw(off+28,71,"p + j",11.2,"It",grey)
    draw(off+28,14,"j",11.2,"It",grey)
    for idx,x in enumerate([off+87,off+167]):
        changed=(idx == 0) == left
        color=green if changed else ink
        letter = ("V","H")[idx]
        index = ("i","l")[idx]
        entry(x,75,letter,index,color)
        entry(x,18,("U","Z")[idx] if changed else letter,
              index+" - p" if changed else index,color)
        line(x,62,x,37,color,1.05 if changed else .6)
        line(x-2.7,41,x,36,color)
        line(x+2.7,41,x,36,color)
        if changed:
            draw(x+18,46,"shift",8.1,"Body",green)
        else:
            draw(x+16,46,"fix",8.1,"Body",grey)
    for y in (75,18):
        pdf.setFillColor(HexColor(grey))
        pdf.circle(off+127, y+1, 1.15, stroke=0, fill=1)
line(215,9,215,112,"#BDCECF",.55)
pdf.showPage()
pdf.save()
