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
extern class Compress {
	function new(level:Int):Void;
	function execute(src:haxe.io.Bytes, srcPos:Int, dst:haxe.io.Bytes, dstPos:Int):{done:Bool, read:Int, write:Int};
	function setFlushMode(f:FlushMode):Void;
	function close():Void;
	static function run(s:haxe.io.Bytes, level:Int):haxe.io.Bytes;
}
#else

import go.Pointer;
import go.Slice;
import go.bytes.Buffer;
import go.compress.Zlib;
import go.compress.zlib.Writer;

class Compress {
	var buf:Buffer;
	var writer:Pointer<Writer>;
	var mode:FlushMode = NO;
	var closed:Bool = false;

	public function new(level:Int) {
		buf = new Buffer();
		writer = Zlib.newWriterLevel(buf, level).sure();
	}

	public function execute(src:haxe.io.Bytes, srcPos:Int, dst:haxe.io.Bytes, dstPos:Int):{done:Bool, read:Int, write:Int} {
		if (srcPos < 0 || srcPos > src.length || dstPos < 0 || dstPos > dst.length)
			throw haxe.io.Error.OutsideBounds;

		var read = 0;
		if (buf.len() == 0 && !closed) {
			read = writer.write(Slice.fromBytes(src).slice(srcPos)).sure();
			switch (mode) {
				case NO:
				case SYNC | FULL:
					writer.flush().sure();
				case FINISH:
					close();
				case BLOCK:
			}
		}

		var out = Slice.fromBytes(dst).slice(dstPos);
		var written:Int = (buf.len() > 0 && out.length > 0) ? buf.read(out).sure() : 0;

		return {
			done: closed && buf.len() == 0,
			read: read,
			write: written
		};
	}

	public function setFlushMode(f:FlushMode) {
		if (f == BLOCK)
			throw new haxe.exceptions.NotImplementedException();
		mode = f;
	}

	public function close() {
		if (!closed) {
			closed = true;
			writer.close().sure();
		}
	}

	public static function run(s:haxe.io.Bytes, level:Int):haxe.io.Bytes {
		var b = new Buffer();
		var w = Zlib.newWriterLevel(b, level).sure();
		w.write(s).sure();
		w.close().sure();
		return b.bytes();
	}
}

#end
