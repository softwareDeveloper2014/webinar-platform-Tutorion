package {
	
	//{ ^_^ import
	import org.jinanoimateydragoncat.utils.L;
	//} ^_^ END OF import
	
	public function traceObject(a:Object, callMethods:Boolean=false):String {
		var s:String=L.traceObject(a, callMethods);
		//if (!s) {return "traceObject ERROR, data:"+a+'\ntype:'+(typeof a);}
		return s.replace('}, {', '}\n,{');
	}
}

//{  History
/* > (timestamp) [ ("+" (added) ) || ("-" (removed) ) || ("*" (modified) )] (text)
 * > 
 */
//}  END OF History

