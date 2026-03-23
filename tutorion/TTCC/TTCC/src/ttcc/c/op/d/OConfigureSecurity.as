// Project TTCC
package ttcc.c.op.d {
	
	//{  import
	import flash.system.Security;
	import ttcc.c.op.AO;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 *
	 * @created 26.05.2012_02#50#23
	 */
	public class OConfigureSecurity extends AO {
		
		//{  CONSTRUCTOR
		
		function OConfigureSecurity (onComplete:Function) {
			super(null, NAME, onComplete);
		}
		//}  END OF CONSTRUCTOR
		
		protected override function start():void {
			for each(var i:String in [
				"vashrepetitor.org"
				,"tutorion.ru"
				,"tutorion.com"
				,"tutorion.fr"
				]) {
				Security.allowDomain(i);
			}
			
			end(AO.OPERATION_RESULT_CODE_SUCCESS);
		}
		
		private var appRef:Application;
		
		//{   ID
		//}   END OF ID
		
		public static const NAME:String='OConfigureSecurity';
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

