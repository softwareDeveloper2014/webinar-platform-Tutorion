// Project CourseLoaderComponent
package ttcc.v.cl.d {
	
	//{  import
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 * 
	 * @created 12.05.2012 19:18
	 */
	public class DUTreeNode {
		
		//{  CONSTRUCTOR
		function DUTreeNode (id:uint, name:String) {
			this.id=id;
			this.name=name;
		}
		//}  END OF CONSTRUCTOR
		
		public function get_id():uint {return id;}
		public function set_id(a:uint):void {id = a;}
		public function get_name():String {return name;}
		public function set_name(a:String):void {name = a;}
		public function get_content():Vector.<DUTreeNode> {return content;}
		public function addContent(a:DUTreeNode):DUTreeNode {
			if (!content) {content = new Vector.<DUTreeNode>;}
			content.push(a);
			return a;
		}

		private var id:uint;
		private var name:String;
		private var content:Vector.<DUTreeNode>;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

