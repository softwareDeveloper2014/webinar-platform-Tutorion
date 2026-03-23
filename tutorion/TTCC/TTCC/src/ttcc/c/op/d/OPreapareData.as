// Project TTCC
package ttcc.c.op.d {
	
	//{  import
	import ttcc.d.a.DUApp;
	import flash.net.registerClassAlias;
	import org.jinanoimateydragoncat.utils.flow.operations.Operation;
	import ttcc.Application;
	import ttcc.c.op.AO;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 *
	 * @created 26.05.2012_02#54#22
	 */
	public class OPreapareData extends AO {
		
		//{  CONSTRUCTOR
		
		function OPreapareData (onComplete:Function, applicationRef:Application) {
			super(null, NAME, onComplete);
			appRef=applicationRef;
		}
		//}  END OF CONSTRUCTOR
		
		protected override function start():void {
			appRef.set_ds(new DUApp());
			
			//registerClassAlias('', );
			
			end(AO.OPERATION_RESULT_CODE_SUCCESS);
		}
		
		private var appRef:Application;
		
		//{   ID
		//}   END OF ID
		
		public static const NAME:String='OPreapareData';
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

