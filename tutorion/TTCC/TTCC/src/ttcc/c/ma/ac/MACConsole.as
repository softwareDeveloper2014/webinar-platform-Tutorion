// Project TTCC
package ttcc.c.ma.ac {
	
	//{  import
	import ttcc.APP;
	import ttcc.Application;
	import ttcc.c.ae.AEApp;
	import ttcc.c.ma.ac.MAPPComponent;
	import ttcc.c.vcm.d.DUMPButton;
	import ttcc.c.ma.ac.MACMP;
	import ttcc.cfg.AppCfg;
	import ttcc.d.a.ARO;
	import ttcc.d.a.DUAppComponentCfg;
	import ttcc.media.PictureStoreroom;
	import ttcc.media.Text;
	//}  END OF import
	
	
	/**
	 * console application component manager
	 * 
	 * 
	 * @created 29.06.2012 8:13
	 */
	public class MACConsole extends MAPPComponent {
		
		//{  CONSTRUCTOR
		
		function MACConsole (app:Application) {
			super(NAME, COMPONENT_ID, 106000, [MACMP.COMPONENT_ID]);
			a=app;
		}
		//}  END OF CONSTRUCTOR
		
		
		public override function listen(eventType:String, details:Object):void {
			super.listen(eventType, details);
			switch (eventType) {
			
			}
		}
		
		protected override function runComponent():void {
			super.runComponent();
			e.listen(getServiceActionName(S_ID_E_COMPONENT_IS_READY), null);
		}
		
		protected override function checkCFG(cfg:DUAppComponentCfg):void {
			super.checkCFG(cfg);
			cfg.setBoolean(ID_AC_CFG_P_MPBUTTON_PRESENT, true);
			cfg.setBoolean(ID_AC_CFG_P_WINDOW_PRESENT, true);
		}
		
		protected override function applyCFG(cfg:DUAppComponentCfg):void {
			super.applyCFG(cfg);
		}
		
		protected override function prepareBeforeStartup():void {
			super.prepareBeforeStartup();
			//prepare agents
			//prepare view
		}
		
		protected override function window__setXYWH(x:Number, y:Number, w:Number, h:Number):void {
			super.window__setXYWH(x,y,w,h);
		}
		
		protected override function window__setInitialVisibility(a:Boolean):void {
			super.window__setInitialVisibility(a);
			Application.setVisibilityConsole(a);
		}
		
		protected override function displayMPButton():void {
			super.displayMPButton();
			e.listen(MACMP.ID_A_ADD_BUTTON, new DUMPButton(
				COMPONENT_ID
				,85000
				,"info_w"
				,"info_w"
				,"info_w"
			));
		}
		
		//{  private 
		private var componentStartedUp:Boolean;
		//}  END OF private
		
		private function get e():AEApp {return get_envRef();}
		private var a:Application;		
		
		//{  id
		//}  END OF id
		
		//{   component cfg properties list
		public static const COMPONENT_ID:String = 'debug_info';
		//}   END OF component cfg properties list
		
		
		//{  events
		//}  END OF events
		
		public static const NAME:String = 'MACConsole';
		
		
		public override function autoSubscribeEvents():Array {
			var events:Array=super.autoSubscribeEvents();if (!events) {events=[];}
			return events.concat([]
			);
		}
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

