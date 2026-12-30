/*
 * Copyright (C)2005-2019 Haxe Foundation
 *
 * Permission is hereby granted, free of charge, to any person obtaining a
 * copy of this software and associated documentation files (the "Software"),
 * to deal in the Software without restriction, including without limitation
 * the rights to use, copy, modify, merge, publish, distribute, sublicense,
 * and/or sell copies of the Software, and to permit persons to whom the
 * Software is furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in
 * all copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING
 * FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER
 * DEALINGS IN THE SOFTWARE.
 */

package haxe.zip;

#if macro
extern class Uncompress {
	function new(?windowBits:Int):Void;
	function execute(src:haxe.io.Bytes, srcPos:Int, dst:haxe.io.Bytes, dstPos:Int):{done:Bool, read:Int, write:Int};
	function setFlushMode(f:FlushMode):Void;
	function close():Void;
	static function run(src:haxe.io.Bytes, ?bufsize:Int):haxe.io.Bytes;
}
#else

import go.Bytes;
import go.Io;
import go.Slice;
import go.bytes.Buffer;
import go.compress.Flate;
import go.compress.Zlib;

class Uncompress {
	final raw:Bool;
	var buf:Buffer;
	var initialized:Bool = false;

	public function new(?windowBits:Int) {
		raw = windowBits != null && windowBits < 0;
		buf = new Buffer();
	}

	public function execute(src:haxe.io.Bytes, srcPos:Int, dst:haxe.io.Bytes, dstPos:Int):{done:Bool, read:Int, write:Int} {
		if (srcPos < 0 || srcPos > src.length || dstPos < 0 || dstPos > dst.length)
			throw haxe.io.Error.OutsideBounds;

		var read:Int = 0;
		if (!initialized) {
			initialized = true;
			var srcReader = Bytes.newReader(Slice.fromBytes(src).slice(srcPos));
			var before = srcReader.len();
			var r = if (raw) {
				Flate.newReader(srcReader);
			}else{
				Zlib.newReader(srcReader).sure();
			};
			Io.copy(buf, r).sure();
			r.close().sure();
			read = before - srcReader.len();
		}

		var out = Slice.fromBytes(dst).slice(dstPos);
		var written:Int = (buf.len() > 0 && out.length > 0) ? buf.read(out).sure() : 0;

		return {
			done: buf.len() == 0,
			read: read,
			write: written
		};
	}

	public function setFlushMode(f:FlushMode) {}

	public function close() {
		buf.reset();
	}

	public static function run(src:haxe.io.Bytes, ?bufsize:Int):haxe.io.Bytes {
		var r = Zlib.newReader(Bytes.newReader(src)).sure();
		var out = Io.readAll(r).sure();
		r.close().sure();
		return out;
	}
}

#end
