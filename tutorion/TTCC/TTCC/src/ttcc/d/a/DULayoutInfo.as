// Project TTCC
package ttcc.d.a {
	
	//{  import
	import ttcc.d.ADU;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 13.09.2012 11:36
	 */
	public class DULayoutInfo extends ADU {
		
		//{  CONSTRUCTOR
		function DULayoutInfo(id:String, labelID:String, componentsList:Array) {
			this.id = id;
			this.labelID = labelID;
			this.componentsList = componentsList;
		}
		public function destruct():void {
		}
		//}  END OF CONSTRUCTOR
		
		public function get_id():String {return id;}
		//public function set_id(a:String):void {id = a;}
		public function get_componentsList():Array {return componentsList;}
		//public function set_componentsList(a:Array):void {componentsList = a;}
		public function get_labelID():String {return labelID;}
		//public function set_id(a:String):void {id = a;}

		private var id:String;
		private var labelID:String;
		private var componentsList:Array;
		
		private var fieldsList:Array=[
			"id"
			,"labelID"
			,"componentsList"
		];
		
		public function toString():String {
			var s:Array=[];
			for each(var i:String in fieldsList) {
				s.push(i.concat('=').concat(this[i]));
			}
			return '{'.concat(s.join(', ')).concat('}');
		}
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

