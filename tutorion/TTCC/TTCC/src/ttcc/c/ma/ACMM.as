// Project TTCC
package ttcc.c.ma {
	
	//{  import
	import org.jinanoimateydragoncat.utils.flow.agents.AbstractAgent;
	import ttcc.Application;
	import ttcc.c.ae.DE;
	import ttcc.d.m.AbstractModel;
	import ttcc.LOG;
	//}  END OF import
	
	
	/**
	 * Abstract Component Main Manager
	 *
	 *
	 * @created 06.08.2012 0:28
	 */
	public class ACMM extends AM {
		
		//{  CONSTRUCTOR
		function ACMM (name:String) {
			super(name);
		}
		//}  END OF CONSTRUCTOR
		
		protected function registerModel(a:Application, m:AbstractModel):void {
			a.get_de().listen(DE.ID_A_REGISTER_MODEL, m);
		}
		
		
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

