// Project TTCC
package ttcc.c.op {
	
	//{  import
	import org.jinanoimateydragoncat.utils.flow.operations.Operation;
	//}  END OF import
	
	
	/**
	 * Abstract Operation
	 * 
	 * 
	 * @created 26.05.2012_02#54#22
	 */
	public class AO extends Operation {
		
		//{  CONSTRUCTOR
		
		function AO (args:Object, name:String, onComplete:Function=null) {
			super(args, name, onComplete);
			set_warningResultCode(1);
		}
		//}  END OF CONSTRUCTOR
		
		protected override function getResultCodeDescription(resultCode:uint):String {
			return ['success', 'failure'][resultCode];
		}
		
		/**
		 * data:
		 */
		public static const OPERATION_RESULT_CODE_SUCCESS:uint = 0;
		/**
		 * data:
		 */
		public static const OPERATION_RESULT_CODE_FAILURE:uint = 1;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

