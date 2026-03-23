package ttcc.d.a {
	
	//{  import
	import ttcc.d.DUAI;
	//}  END OF import
	
	
	/**
	 * describes how cpecific user can acces UserDataUnit
	 * details: contains list of access rights. Each right corresponds to each user data unit  object's property 
	 *
	 *
	 * @created 22.05.2012 19:42
	 */
	public class DUAIUserAccessInfo extends DUAI {
		
		//{  id
		/**
		 * read
		 */
		public static const ID_A_R__STREAMING_ON:uint=nextID;
		/**
		 * read
		 */
		public static const ID_A_R__STREAM_SOUND_ON:uint=nextID;
		/**
		 * read
		 */
		public static const ID_A_R__STREAMNAME:uint=nextID;
		/**
		 * read
		 */
		public static const ID_A_R__CHAT_TYPING:uint=nextID;
		/**
		 * read
		 */
		public static const ID_A_R__HAND_UP:uint=nextID;
		public static const ID_A_R__CHAT_BAN:uint=nextID;
		
		
		
		/**
		 * write
		 */
		public static const ID_A_W__STREAMING_ON:uint=nextID;
		/**
		 * write
		 */
		public static const ID_A_W__STREAM_SOUND_ON:uint=nextID;
		/**
		 * write
		 */
		public static const ID_A_W__STREAMNAME:uint=nextID;
		/**
		 * write
		 */
		public static const ID_A_W__CHAT_TYPING:uint=nextID;
		/**
		 * write
		 */
		public static const ID_A_W__HAND_UP:uint=nextID;
		/**
		 * write
		 */
		public static const ID_A_W__CHAT_BAN:uint=nextID;
		//}  END OF id
		
		public static function get nextID():uint {lastID+=1;return lastID;}
		private static var lastID:uint=0;
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

