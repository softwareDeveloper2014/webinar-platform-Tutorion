// Project TTCC
package ttcc.d.s {
	
	//{  import
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 * 
	 * @created 14.08.2012 4:23
	 */
	public class DUResource {
		
		//{  CONSTRUCTOR
		function DUResource (filename:String, groupID:String, groupIsCritical:Boolean):void {
			this.filename = filename;
			this.groupID = groupID;
			this.groupIsCritical = groupIsCritical;
		}
		//}  END OF CONSTRUCTOR
		
		public function get_filename():String {return filename;}
		public function set_filename(a:String):void {filename = a;}
		public function get_groupID():String {return groupID;}
		public function set_groupID(a:String):void {groupID = a;}
		public function get_groupIsCritical():Boolean {return groupIsCritical;}
		public function set_groupIsCritical(a:Boolean):void {groupIsCritical = a;}
		public function get_loaded():Boolean {return loaded;}
		public function set_loaded(a:Boolean):void {loaded = a;}
		
		private var filename:String;
		private var groupID:String;
		private var groupIsCritical:Boolean;
		private var loaded:Boolean;
		
		public function toString():String {
			return "filename:"+filename+";groupID="+groupID+";groupIsCritical="+groupIsCritical;
		}
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

