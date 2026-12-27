using System.Linq;
using System.Collections.Generic;
static public class CDS /*Commute Data Script*/
{
    /*
        privateやpublicから始まるところを消さないでください。
        CPLやCDの{}の中も消さないでください。
        CDは相対座標。
        (x,y)
    */
    private class CD /*Commute Data*/
    {
        public int DX { get; set; }
        public int DY { get; set; }
        public CD(int dx, int dy)
        {
            DX = dx;
            DY = dy;
        }
    }
    static private Dictionary<int, List<CD>> CDD /*Commute Data Dictionary*/ = new Dictionary<int, List<CD>>();
    static public void CDD_Setting(int x)
    {
        CDD[0x02] = [
            new CD(1,1),
            new CD(1,0),
            new CD(2,0),
            new CD(3,0),
            new CD(4,0)
        ];
        CDD[0x03] = [
            new CD(1,0)
        ];
        CDD[0x04] = [
            new CD(1,0),
            new CD(2,0),
            new CD(3,0),
        ];
        CDD[0x05] = [
            new CD(0,1)
        ];
        CDD[0x06] = [
            new CD(0,-1)
        ];
        CDD[0x07] = [
            new CD(-1,1)
        ];
        CDD[0x08] = [
            new CD(-1,0)
        ];
        CDD[0x09] = [
            new CD(0,x == 0 ? 1 : x),
        ];
        CDD[0x0A] = [
            new CD(1, 0),
            new CD(2, 0),
            new CD(-1, 0),
            new CD(-2, 0),
            new CD(0, -1),
            new CD(0, -2),
            new CD(0, 1),
            new CD(0, 2),
            new CD(1, -1),
            new CD(2, -2),
            new CD(-1, -1),
            new CD(-2, -2),
            new CD(1, 1),
            new CD(2, 2),
            new CD(-1, 1),
            new CD(-2, 2)
        ];
    }
    static public List<(int X, int Y)> CPL(int x, int y,int kind) /*Change Position List*/
    {
        return CDD[kind].Select(cd => (x + cd.DX,y + cd.DY)).ToList();
    }
}