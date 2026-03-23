// Project TTCC
package ttcc.d.m {
	
	//{  import
	import ttcc.d.i.ISerializable;
	import ttcc.d.m.AbstractModel;
	import ttcc.d.s.WBUpdateModelMessage;
	import ttcc.LOG;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 * 
	 * @created 31.08.2012 0:56
	 */
	public class WBComModel extends AbstractModel {
		
		//{  CONSTRUCTOR
		function WBComModel () {
		}
		public override function destruct():void {
			super.destruct();
		}
		//}  END OF CONSTRUCTOR
		
		//{  write access
		public function addUpdates(a:Array):void {
			for each(var i:WBUpdateModelMessage in a) {
				addUpdate(i, true);
			}
		}
		public function addUpdate(a:WBUpdateModelMessage, fromServer:Boolean=false):void {
			newMessagesList.push(a);
			lastUpdateMessage=a;
			if (!fromServer) {transfer(ID_P_A_ADD_MESSAGES);}
			reflect(ID_P_UPDATES);
		}
		//}  END OF write access
		
		
		//{  read
		//public function get_messagesList():Array {return messagesList;}//not used
		/**
		 * [WBUpdateModelMessage]
		 */
		public function get_newUpdatesList():Array {
			var l:Array=newMessagesList;newMessagesList=[];return l;
		}
		//}  END OF read
		
		//{   private 
		//}   END OF private
		
		
		//{  model contens
		private var lastUpdateMessage:WBUpdateModelMessage;
		/**
		 * [WBUpdateModelMessage]
		 */
		private var newMessagesList:Array=[];
		//}  END OF model contens
		
		//{  property id
		private static const ID_P_A_ADD_MESSAGES:uint=0;
		public static const ID_P_UPDATES:uint=1;
		//}  END OF property id
		
		
		//{  reflection
		protected override function resetModel(updateFromDataport:Boolean=false):void {
			newMessagesList=[];
			lastUpdateMessage=null;
			
			//markForReflect(ID_P_CLEAR_MESSAGES);
			markForReflect(ID_P_UPDATES);
		}
		//}  END OF reflection
		
		//{  working with data
		/**
		 * override and place your code here
		 * @param	elementID
		 * @return rawData
		 */
		protected override function serialize(elementID:uint):Object {
			switch (elementID) {
			
			case ID_P_A_ADD_MESSAGES:return serializeArray([lastUpdateMessage]);break;
			
			//case ID_P_UPDATES:return /*serializeArray(messagesList)*/null;break;
			
			}
			return null;
		}
		
		/**
		 * 
		 * @param	elementID
		 * @param	rawData
		 */
		protected override function deserializeAndStore(elementID:uint, rawData:Object):void {
			switch (elementID) {
			
			case ID_P_A_ADD_MESSAGES:addUpdates(deserializeArray(rawData, WBUpdateModelMessage));break;
			
			//case ID_P_UPDATES:/*messagesList=deserializeArray(rawData, WBUpdateModelMessage);*/break;
			
			
			}
		}
		//}  END OF working with data
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

