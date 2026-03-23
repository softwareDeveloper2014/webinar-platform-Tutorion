// Project TTCC
package ttcc.c.vcm.d {
	
	//{  import
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 20.08.2012 10:37
	 */
	public interface IDUMPElement {
		
		/**
		 * @param	position -1 = any; 333333 = middle; 666666 = end;
		 */
		function get_position():int;
		function set_position(a:int):void;
		function get_id():String;
		function set_id(a:String):void;
		
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

