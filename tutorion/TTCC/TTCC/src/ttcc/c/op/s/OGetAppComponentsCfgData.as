// Project TTCC
package ttcc.c.op.s {
	
	//{  import
	import ttcc.c.op.AO;
	import ttcc.cfg.SP;
	import ttcc.d.dp.DPAppComponentsCfg;
	import ttcc.n.a.HTTPXMLServerAdaptor;
	//}  END OF import
	
	
	/**
	 * 
	 * 
	 *
	 * @created 18.06.2012 19:53
	 */
	public class OGetAppComponentsCfgData extends AO {
		
		//{  CONSTRUCTOR
		
		function OGetAppComponentsCfgData (onComplete:Function, httpXMLAdaptor:HTTPXMLServerAdaptor) {
			super(null, NAME, onComplete);
			this.httpXMLAdaptor=httpXMLAdaptor;
		}
		//}  END OF CONSTRUCTOR
		
		protected override function start():void {
			httpXMLAdaptor.reqXML(SP.getApiUrl(), SP.ID_METHOD_HTTP_GET_APP_COMPONENTS_CFG_DATA, null, el_xmlData);
		}
		
		private function el_xmlData(d:XML, e:Boolean):void {
			if (e) {
				log('error occured');
				end(OPERATION_RESULT_CODE_FAILURE);
				return;
			}
			
			var dp:DPAppComponentsCfg=new DPAppComponentsCfg(d);
			data=dp.get_data();
			
			end(OPERATION_RESULT_CODE_SUCCESS);
		}
		
		private var httpXMLAdaptor:HTTPXMLServerAdaptor;
		
		//{   ID
		/**
		 * data:DUAppComponentsCfg
		 */
		public static const OPERATION_RESULT_CODE_SUCCESS:uint=0;
		//}   END OF ID
		
		public static const NAME:String='OGetAppComponentsCfgData';
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

