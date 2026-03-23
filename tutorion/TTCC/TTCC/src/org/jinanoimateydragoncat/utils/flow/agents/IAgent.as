package org.jinanoimateydragoncat.utils.flow.agents {
	
	//{  import
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 09.06.2011 2:38
	 */
	public interface AbstractAgent {
		
		function listen(eventType:String, details:Object):void;
		function get_envRef():AbstractAgent;
		function isAlive():Boolean;
		function setAlive(a:Boolean):void;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 09.06.2011_02#57#57 + get_envRef():AbstractAgent {return envRef;}
 * > 
 */
//}  END OF History

