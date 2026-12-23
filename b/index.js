const fs = require('fs');
async function main() {
    const oc = fs.readFileSync('main.b', 'utf8');
    var code = '';
    // trim whitespace
    //for (oci of oc) if (oci.trim() != '') code += oci;
    for (var i = 0; i<code.length; i++) {
        const oci = code[i];
        for (var j=code[i])
    }
    // remove comments
    for (var i=0; i<code.length-1; i++) {
        if (code[i] == '/' && code[i+1] == '*') {
            for (var j = i+1; j<code.length; j++) {
                if (code[j]=='*'&&code[j+1]=='/') {
                    code = code.substring(0,i) + code.substring(j+2);
                    i=j+s2;
                    break;
                }
                if (j==code.length-1) throw new Error("Error: unclosed comment");
            }
        }
    }
    console.log(code);
}
main();