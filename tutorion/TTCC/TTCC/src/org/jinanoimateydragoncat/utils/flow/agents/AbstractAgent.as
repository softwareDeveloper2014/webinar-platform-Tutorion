package org.jinanoimateydragoncat.utils.flow.agents {
	
	//{  import
	import org.jinanoimateydragoncat.utils.flow.agents.AbstractAgentEnvironment;
	//}  END OF import
	
	public class AbstractAgent {
		
		//{  CONSTRUCTOR
		
		function AbstractAgent (name:String) {
			this.name = name;
		}
		//}  END OF CONSTRUCTOR
		
		//{  input 
		
		public function listen(eventType:String, details:Object):void {
			// override and place your code here
		}
		
		public function autoSubscribeEvents():Array {
			// override and place your code here
			return [];
		}
		//}  END OF input
		
		internal final function placed(env:AbstractAgentEnvironment):void {
			envRef = env;
			if (enableAfterPlacement) {alive = true;}
		}
		
		public function get_envRef():AbstractAgentEnvironment {return envRef;}
		
		public function isAlive():Boolean {return alive;}
		public function setAlive(a:Boolean):void {alive=a;}
		
		protected var alive:Boolean;
		protected var enableAfterPlacement:Boolean=true;
		private var envRef:AbstractAgentEnvironment;
		/**
		 * agent name
		 */
		public function get_name():String {return name;}
		private var name:String;
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 31.08.2012 0:51 * get_envRef():AbstractAgent-->AbstractAgentEnvironment
 * > 
 */
//}  END OF History

