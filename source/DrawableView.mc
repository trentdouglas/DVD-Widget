import Toybox.Graphics;
import Toybox.WatchUi;

//! View class for Drawable
class DrawableView extends WatchUi.View {

    // private var _train as Drawable;
    // private var _backdrop as Drawable;
    private var _cloud as Bitmap;

    //! Constructor
    public function initialize() {
        View.initialize();
        _cloud = new WatchUi.Bitmap({:rezId=>$.Rez.Drawables.dvd, :locX=>0, :locY=>50});
    }

    //! Load the resources
    //! @param dc Device context
    public function onLayout(dc as Dc) as Void {
        WatchUi.animate(_cloud, :locX, WatchUi.ANIM_TYPE_LINEAR, 0, dc.getWidth(), (dc.getWidth()-10)/25, null);
        WatchUi.animate(_cloud, :locY, WatchUi.ANIM_TYPE_LINEAR, 50, dc.getHeight(), (dc.getHeight()-100)/25, null);
    }

    //! Restore the state of the app and prepare the view to be shown
    public function onShow() as Void {
    }

    //! Update the view
    //! @param dc Device context
    var reverseX = false;
    var reverseY = false;
    var xMax = 0;
    var yMax = 0; 
    var xMaxCorner = 100;
    var yMaxCorner = 62;

    public function onUpdate(dc as Dc) as Void {
        dc.setColor(Graphics.COLOR_WHITE, Graphics.COLOR_BLACK);
        dc.fillRectangle(0, 0, dc.getWidth(), dc.getHeight());
        _cloud.draw(dc);

        var clockTime = System.getClockTime();
        var timeString = Lang.format("$1$:$2$", [clockTime.hour, clockTime.min.format("%02d")]);

        dc.setColor(Graphics.COLOR_BLACK, Graphics.COLOR_WHITE);
        dc.drawText(135, 18, Graphics.FONT_GLANCE, timeString, Graphics.TEXT_JUSTIFY_CENTER);

        if (xMax == 0) {
            xMax = dc.getWidth() - 35;
        }
        if (yMax == 0) {
            yMax = dc.getHeight() - 27;
        }
        
        var y = _cloud.locY;
        var x = _cloud.locX;

        // If the cloud reaches the end, reverseX direction with an animation
        if ((y >= yMax || y <= 0) || (x >= xMax || x <= 0) || ((x+30 >= xMaxCorner && y+30 <= yMaxCorner) || ((x+30 >= xMaxCorner && x >= xMaxCorner) && y <= yMaxCorner && !((x+30 >= xMaxCorner && y + 30 <= yMaxCorner))))) {
            WatchUi.cancelAllAnimations();
            //System.println("WALL");
            if ((x >= xMax || x <= 0) || (x+30 >= xMaxCorner && y+30 <= yMaxCorner)){
                reverseX = !reverseX;
                var xStart = xMax-1;
                var xStart2 = 1;
                if (x+30 >= xMaxCorner && y+30 <= yMaxCorner){
                    xStart = xMaxCorner-30;
                    xStart2 = xMaxCorner-30;
                }
                if (reverseX) {
                    //System.println("X: "+xStart+" to 0");
                    WatchUi.animate(_cloud, :locX, WatchUi.ANIM_TYPE_LINEAR, xStart, 0, xStart/25, null);
                    
                    if (reverseY){
                        if (y-1 < 0){
                            y = dc.getHeight();
                        }
                        //System.println("Y: "+(y-1)+" to 0");
                        WatchUi.animate(_cloud, :locY, WatchUi.ANIM_TYPE_LINEAR, y-1, 0, (y-1)/25, null);
                        
                    } else{
                        //System.println("Y: "+ y + " to " + dc.getHeight());
                        WatchUi.animate(_cloud, :locY, WatchUi.ANIM_TYPE_LINEAR, y, dc.getHeight(), (dc.getHeight()-y)/25, null);
                        
                    }
                } else {
                    WatchUi.animate(_cloud, :locX, WatchUi.ANIM_TYPE_LINEAR, xStart2, dc.getWidth(), (dc.getWidth()-xStart2)/25, null);
                    //System.println("X: "+xStart2+" to " + dc.getWidth());
                    if (reverseY){
                        if (y-1 < 0){
                            y = dc.getHeight();
                        }
                        //System.println("Y: "+ (y-1) + " to 0");
                        WatchUi.animate(_cloud, :locY, WatchUi.ANIM_TYPE_LINEAR, y-1, 0, (y-1)/25, null);
                        
                    } else{
                        //System.println("Y: "+ y + " to " + dc.getHeight());
                        WatchUi.animate(_cloud, :locY, WatchUi.ANIM_TYPE_LINEAR, y, dc.getHeight(), (dc.getHeight()-y)/25, null);
                        
                    }
                }
            }
            if ((y >= yMax || y <= 0) || ((x+30 >= xMaxCorner && x >= xMaxCorner) && y <= yMaxCorner && !((x+30 >= xMaxCorner && y + 30 <= yMaxCorner)))){
                reverseY = !reverseY;
                var yStart = yMax-1;
                var yStart2 = 1;
                if ((x+30 >= xMaxCorner && x >= xMaxCorner) && y <= yMaxCorner && !((x+30 >= xMaxCorner && y + 30 <= yMaxCorner))){
                    yStart = yMaxCorner;
                    yStart2 = yMaxCorner;
                }
                if (reverseY) {
                    //System.println("Y: "+yStart+" to 0");
                    WatchUi.animate(_cloud, :locY, WatchUi.ANIM_TYPE_LINEAR, yStart, 0, (yStart)/25, null);
                    if (reverseX) {
                        if (x-1 < 0){
                            x = dc.getWidth();
                        }
                        //System.println("X: "+ (x-1) + " to 0");
                        WatchUi.animate(_cloud, :locX, WatchUi.ANIM_TYPE_LINEAR, x-1, 0, (x-1)/25, null);
                        
                    } else {
                        //System.println("X: "+ x + " to " + dc.getWidth());
                        WatchUi.animate(_cloud, :locX, WatchUi.ANIM_TYPE_LINEAR, x, dc.getWidth(), (dc.getWidth()-x)/25, null);
                        
                    }
                } else {
                    //System.println("Y: "+yStart2+" to " + dc.getHeight());
                    WatchUi.animate(_cloud, :locY, WatchUi.ANIM_TYPE_LINEAR, yStart2, dc.getHeight(), (dc.getHeight()-yStart2)/25, null);
                    
                    if (reverseX) {
                        if (x-1 < 0){
                            x = dc.getWidth();
                        }
                        //System.println("X: "+ (x-1) + " to 0");
                        WatchUi.animate(_cloud, :locX, WatchUi.ANIM_TYPE_LINEAR, x-1, 0, (x-1)/25, null);

                    } else {
                        //System.println("X: "+ x + " to " + dc.getWidth());
                        WatchUi.animate(_cloud, :locX, WatchUi.ANIM_TYPE_LINEAR, x, dc.getWidth(), (dc.getWidth()-x)/25, null);
                    }
                }
            }
        }
    }
}
