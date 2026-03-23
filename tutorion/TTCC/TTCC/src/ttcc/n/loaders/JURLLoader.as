// Project Connect
package ttcc.n.loaders {
	
	//{  import
	import flash.net.URLLoader;
	import flash.net.URLRequest;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 *
	 * @created 17.05.2012 1:09
	 */
	public class JURLLoader extends URLLoader {
		
		//{  CONSTRUCTOR
		/**
		 * 
		 * @param	a request
		 */
		function JURLLoader (a:URLRequest=null) {
			r=a;
			super(a);
		}
		//}  END OF CONSTRUCTOR
		
		
		/**
		 * @param	a request
		 */
		public override function load(a:URLRequest):void {
			r=a;
			super.load(a);
		}
		
		/**
		 * request
		 */
		public function get_r():URLRequest {return r;}
		private var r:URLRequest;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

