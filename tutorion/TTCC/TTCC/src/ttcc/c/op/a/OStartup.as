// Project TTCC
package ttcc.c.op.a {
	
	//{  import
	import org.jinanoimateydragoncat.utils.flow.operations.Operation;
	import ttcc.Application;
	import ttcc.c.ma.MApp;
	import ttcc.c.ma.MAppStartup;
	import ttcc.c.op.AO;
	import ttcc.c.op.d.OPreapareData;
	import ttcc.c.op.v.OPreapareView;
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 * 
	 * @created 26.05.2012_02#54#22
	 */
	public class OStartup extends AO {
		
		//{  CONSTRUCTOR
		
		function OStartup (onComplete:Function, applicationRef:Application) {
			super(null, NAME, onComplete);
			appRef=applicationRef;
			start();
		}
		//}  END OF CONSTRUCTOR
		
		protected override function start():void {
			//0 
			operations.push(new OPrepareLogging(completed, appRef));
			//1
			operations.push(new OPreapareData(completed, appRef));
			//2
			operations.push(new OPreapareView(completed, appRef));
			//3
			operations.push(new OPrepareAgents(completed, appRef));
			completed(null);
		}
		
		private var operations:Vector.<Operation>=new Vector.<Operation>;
		
		private function completed(operation:Operation):Boolean {
			if (operations.length>0) {
				operations.shift().startOperation();
				return false;
			}
			
			appRef.get_ae().listen(MAppStartup.ID_A_STARTEDUP, null);
			end(OPERATION_RESULT_CODE_SUCCESS);
			return false;
		}
		
		private var appRef:Application;
		
		//{   ID
		/**
		 * data:
		 */
		public static const OPERATION_RESULT_CODE_SUCCESS:uint = 0;
		/**
		 * data:
		 */
		public static const OPERATION_RESULT_CODE_FAILURE:uint = 1;
		
		//}   END OF ID
		
		public static const NAME:String='OStartup';
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

