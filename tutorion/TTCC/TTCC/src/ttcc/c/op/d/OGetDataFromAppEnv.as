// Project TTCC
package ttcc.c.op.d {
	
	//{  import
	import flash.display.Stage;
	import flash.external.ExternalInterface;
	import ttcc.c.op.AO;
	import ttcc.d.dsp.DUAppEnvData;
	import ttcc.LOGGER;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 26.05.2012_02#52#42
	 */
	public class OGetDataFromAppEnv extends AO {
		
		//{  CONSTRUCTOR
		
		function OGetDataFromAppEnv (onComplete:Function, stageRef:Stage) {
			super(null, NAME, onComplete);
			this.stageRef=stageRef;
		}
		//}  END OF CONSTRUCTOR
		
		protected override function start():void {
				log('getFromExternalInterface()', 0);
			// TODO: недопустимо: инкапсулировать в браузере
			// TODO: it is inadmissible, all inquiries to browser must be incapsulated by JS(java script^_^)
			try {
				var swfPageURL:String=ExternalInterface.call("document.location.href.toString");
			} catch (e:Error) {
				log(LOGGER.traceObject(e), 2);
				//fscommand('quit');
				end(OPERATION_RESULT_CODE_FAILURE);
			}
			if (!stageRef||!stageRef.loaderInfo.parameters) {
				log('!stageRef||!stageRef.loaderInfo.parameters',2);
				end(OPERATION_RESULT_CODE_FAILURE);
			}
			
			data=new DUAppEnvData();
			var p:Object=stageRef.loaderInfo.parameters;
			
			DUAppEnvData(data).construct(
				swfPageURL
				,p.req_url
				,p.user_id
				,p.room_id
				,p.con_id
				,p.token
				,p.settingsXML
				,p.rep
			);
			end(OPERATION_RESULT_CODE_SUCCESS);
		}
		
		private var stageRef:Stage;
		
		//{   ID
		/**
		 * data:DUAppEnvData
		 */
		public static const OPERATION_RESULT_CODE_SUCCESS:uint=0;
		//}   END OF ID
		
		public static const NAME:String='OGetDataFromAppEnv';
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

