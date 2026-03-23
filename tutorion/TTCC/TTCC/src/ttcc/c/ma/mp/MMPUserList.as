// Project TTCC
package ttcc.c.ma.mp {
	
	//{  import
	import flash.events.Event;
	import ttcc.APP;
	import ttcc.Application;
	import ttcc.c.ae.AEApp;
	import ttcc.c.vcm.d.DUMPButton;
	import ttcc.c.vcm.d.DUMPElement;
	import ttcc.c.vcm.VCMMainPanel;
	import ttcc.LOG;
	import ttcc.LOGGER;
	import ttcc.media.Text;
	//}  END OF import
	
	
	/**
	 * main panel 
	 *
	 *
	 * @created 23.08.2012 0:06
	 */
	public class MMPUserList extends AM {
		
		//{  CONSTRUCTOR
		
		function MMPUserList (app:Application) {
			super(NAME);
			a=app;
		}
		//}  END OF CONSTRUCTOR
		
		public override function listen(eventType:String, details:Object):void {
			//var r:ARO;
			
			switch (eventType) {
				
				case ID_A_RUN:
					// TODO: add user list
					break;
					
				
			}
		}
		
		
		
		private function get e():AEApp {return get_envRef();}
		private var a:Application;		
		
		//{  id
		public static const ID_A_RUN:String=NAME+'>ID_A_RUN';
		//}  END OF id
		
		//{  events
		//public static const ID_E_PLAYBACK_RESUME:String=NAME+'>ID_E_PLAYBACK_RESUME';
		//}  END OF events
		
		
		public static const NAME:String = 'MMPUserList';
		
		public override function autoSubscribeEvents():Array {
			return [
				ID_A_RUN
			];
		}
		
		
	}
}


//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

