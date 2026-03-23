package ttcc.v.mp {
	
	//{  import
	import org.aswing.Component;
	import org.aswing.JPanel;
	//}  END OF import
	
	
	/**
	 * base element - template
	 * 
	 * 
	 * @created 14.05.2012 21:36
	 */
	public class VCMainPanelBasePanelElement implements VCMainPanelIPanelElement {
		
		//{  CONSTRUCTOR
		function VCMainPanelBasePanelElement () {
		}
		//}  END OF CONSTRUCTOR
		
		
		public function setOwner(a:VCMainPanel):void {
			owner=a;
		}
		public function getComponent():Component {
			return com;
		}
		public function getID():String {
			return id;
		}
		
		protected function de(type:String, details:Object):void {
			el(this, type, details);
		}
		
		protected var id:String;
		protected var el:Function;
		protected var owner:VCMainPanel;
		protected var com:Component;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

