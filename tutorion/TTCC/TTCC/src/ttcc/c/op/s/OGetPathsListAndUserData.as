// Project TTCC
package ttcc.c.op.s {
	
	//{  import
	import ttcc.c.op.AO;
	import ttcc.cfg.SP;
	import ttcc.d.dsp.DUApiAndStoragePaths;
	import ttcc.n.a.HTTPXMLServerAdaptor;
	//}  END OF import
	
	
	/**
	 * 
	 *
	 *
	 * @created 28.05.2012 15:19
	 */
	public class OGetPathsListAndUserData extends AO {
		
		//{  CONSTRUCTOR
		
		function OGetPathsListAndUserData (onComplete:Function, httpXMLAdaptor:HTTPXMLServerAdaptor, settingsXML:String) {
			super(null, NAME, onComplete);
			this.httpXMLAdaptor=httpXMLAdaptor;
			this.settingsXML=settingsXML;
		}
		//}  END OF CONSTRUCTOR
		
		protected override function start():void {
			httpXMLAdaptor.reqXML(SP.getApiUrl(), SP.ID_METHOD_HTTP_GET_USER_DATA, null, el_xmlData);
		}
		
		private function el_xmlData(d:XML, e:Boolean):void {
			if (e) {
				log('error occured');
				end(OPERATION_RESULT_CODE_FAILURE);
				return;
			}
			data=new DUApiAndStoragePaths;
			DUApiAndStoragePaths(data).construct(
				d.user.@username
				,d.user.@fms_addr
				,String(d.user.@fms_addr).replace("rtmp:","rtmfp:")
				,d.user.@file_addr
				,d.user.@help_addr
				,d.user.@p2p_addr
				,d.user.@pen_socket_addr
				,d.user.@room_title
				,d.user.@username2
				,d.user.@ava
				,d.user.@ava_small
			);
			
			end(OPERATION_RESULT_CODE_SUCCESS);
		}
		
		private var httpXMLAdaptor:HTTPXMLServerAdaptor;
		private var settingsXML:String;
		
		//{   ID
		/**
		 * data:DUApiAndStoragePaths
		 */
		public static const OPERATION_RESULT_CODE_SUCCESS:uint=0;
		//}   END OF ID
		
		public static const NAME:String='OGetPathsListAndUserData';
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

