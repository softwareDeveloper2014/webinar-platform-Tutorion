// Project TTCC
package ttcc.d.m {
	
	//{  import
	import org.jinanoimateydragoncat.works.cyber_modules.d.SSTM;
	import ttcc.d.i.ISerializable;
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 * 
	 * @created 01.08.2012 14:35
	 */
	public class AbstractModel extends SSTM {
		
		//{  CONSTRUCTOR
		function AbstractModel () {
			//set_rawDataReceiver(dataReceiver);
		}
		//}  END OF CONSTRUCTOR
		
		
		private function dataReceiver(modelID:String, elementID:uint, rawData:Object):void {
		}
		
		//{  helpers
		protected function serializeArray(list:Array):Array {
			var b:Array=[];
			for each(var i:ISerializable in list) {b.push(i.toObject());}
			return b;
		}
		protected function deserializeArray(list:Array, c:Class):Array {
			var b:Array=[];
			for each(var i:Object in list) {b.push(c['fromObject'](i));}
			return b;
		}
		//}  END OF helpers
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

