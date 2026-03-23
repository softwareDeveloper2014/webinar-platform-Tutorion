package ttcc {
	
	//{  import
	import flash.utils.Dictionary;
	//}  END OF import
	
	/**
	 * Object pool
	 */
	public class OP {
		
		 
		/**
		 * getInstance
		 */
		public static function g(c:Class):* {
			var i:*=pool[c];
			if (!i) {i=new c();}
			
			var cd:Dictionary=poolNext[c];
			if (!cd) {
				cd=new Dictionary();
				poolNext[c]=cd;
			}
			
			pool[c]=cd[i];
			cd[i]=null;
			
			return i;
		}
		
		/**
		 * returnInstance
		 */
		public static function r(c:Class, i:*):void {
			var cd:Dictionary=poolNext[c];
			if (!cd) {
				cd=new Dictionary();
				poolNext[c]=cd;
			}
			cd[i]=pool[c];
			pool[c]=i;
		}
		
		/**
		 * d[classname]d[instance]=*
		 */
		private static var pool:Dictionary=new Dictionary();
		/**
		 * d[classname]=*
		 */
		private static var poolNext:Dictionary=new Dictionary();
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

