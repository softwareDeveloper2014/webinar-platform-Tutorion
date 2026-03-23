// Project Connect
package ttcc.n.loaders {
	import flash.net.URLLoaderDataFormat;
	import ttcc.LOG;
	
	//{  import
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 04.09.2012 23:22
	 */
	public class BinaryDataRequest extends GenericDataRequest {
		
		//{  CONSTRUCTOR
		/**
		 * 
		 * @param	listenerRef function(operationResultData:Object, operationResultCode:uint):void
		 * @param	url
		 * @param	method 0-POST, 1-GET
		 * @param	data (for POST only)
		 * @param	timeLimit 0-unlimited
		 */
		function BinaryDataRequest (listenerRef:Function, url:String, method:uint=0, data:Object=null, timeLimit:Number = 0) {
			super(listenerRef, url, method, data, timeLimit);
		}
		//}  END OF CONSTRUCTOR
		
		protected override function prepareURLLoader(a:JURLLoader):void {
			a.dataFormat=URLLoaderDataFormat.BINARY;
		}
		
		//{  id
		/**
		 * operationResultData:ByteArray
		 */
		public static const ID_ER_NO_ERROR:uint=0;
		//}  END OF id
		
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

