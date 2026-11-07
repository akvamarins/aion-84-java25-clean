import java.io.*;
import java.nio.file.*;
import java.util.zip.Inflater;

/**
 * Aion PAK extractor - RETAIL FIX 7.9
 * Fixed: supports both file and folder as input.
 * Usage:
 *   java PakExtract "D:\Aion\Data\World\World.pak" "geo_work"
 *   java PakExtract "D:\Aion\Data" "geo_work"  - will scan all .pak files
 * Record layout (little endian):
 *   AF B4 FC FB | uint32 version | uint32 flags | uint32 crc | uint16 unk | uint32 csize | uint32 usize | uint32 nameLen | name | data[csize]
 */
public class PakExtract {
    public static void main(String[] a) throws Exception {
        if (a.length < 2) {
            System.out.println("Usage: java PakExtract <pak_file_or_folder> <out_dir>");
            System.out.println("Example: java PakExtract \"D:\\AION Free-to-Play 7.9\\Data\\World\\World.pak\" \"geo_work\"");
            System.out.println("Example: java PakExtract \"D:\\AION Free-to-Play 7.9\\Data\" \"geo_work\"");
            return;
        }
        File input = new File(a[0]);
        File outDir = new File(a[1]);
        outDir.mkdirs();

        if (input.isDirectory()) {
            System.out.println("Input is folder, scanning for .pak files in: " + input.getAbsolutePath());
            // Recursively find .pak files
            Files.walk(input.toPath())
                .filter(p -> p.toString().toLowerCase().endsWith(".pak"))
                .forEach(p -> {
                    try {
                        System.out.println("\n=== Extracting: " + p + " ===");
                        extractPak(p.toFile(), outDir);
                    } catch (Exception e) {
                        System.out.println("FAIL: " + p + " - " + e.getMessage());
                    }
                });
        } else if (input.isFile()) {
            extractPak(input, outDir);
        } else {
            System.out.println("ERROR: Input not found: " + input.getAbsolutePath());
            System.out.println("If you passed folder \"Data\", use full path like \"D:\\AION Free-to-Play 7.9_22.10.2026\\Data\\World\\World.pak\"");
        }
    }

    static void extractPak(File pak, File outDir) throws Exception {
        if (!pak.exists()) {
            System.out.println("NOT FOUND: " + pak.getAbsolutePath());
            return;
        }
        // Prevent AccessDenied when path is directory
        if (pak.isDirectory()) {
            System.out.println("SKIP: " + pak.getAbsolutePath() + " is directory, not file. Use file path to .pak");
            return;
        }
        byte[] b = Files.readAllBytes(pak.toPath());
        int pos = 0, count = 0;
        while (pos + 30 <= b.length) {
            if ((b[pos] & 0xFF) != 0xAF || (b[pos + 1] & 0xFF) != 0xB4 || (b[pos + 2] & 0xFF) != 0xFC || (b[pos + 3] & 0xFF) != 0xFB) {
                pos++;
                continue;
            }
            int csize = le32(b, pos + 18);
            int usize = le32(b, pos + 22);
            int nlen = le32(b, pos + 26);
            if (nlen <= 0 || nlen > 300 || pos + 30 + nlen + csize > b.length) {
                pos++;
                continue;
            }
            String name = new String(b, pos + 30, nlen, "UTF-8");
            if (!name.matches("[\\x20-\\x7E]+")) {
                pos++;
                continue;
            }
            int dstart = pos + 30 + nlen;
            byte[] raw;
            if (csize == 0 || csize == usize) {
                raw = new byte[usize];
                System.arraycopy(b, dstart, raw, 0, usize);
            } else {
                raw = inflate(b, dstart, csize, usize);
            }
            if (raw == null) {
                System.out.println("SKIP(inflate fail): " + name);
                pos = dstart + csize;
                continue;
            }
            File out = new File(outDir, name.replace('/', File.separatorChar));
            out.getParentFile().mkdirs();
            Files.write(out.toPath(), raw);
            count++;
            if (count % 100 == 0 || name.contains("models.mesh") || name.endsWith(".geo")) {
                System.out.println("OK " + name + " (" + usize + " bytes" + (csize != usize ? ", from " + csize : "") + ")");
            }
            pos = dstart + csize;
        }
        System.out.println("extracted from " + pak.getName() + ": " + count + " files");
        // Check for models.mesh
        File mesh = new File(outDir, "models.mesh");
        if (mesh.exists()) {
            System.out.println("SUCCESS: models.mesh found, size: " + (mesh.length() / 1024 / 1024) + " MB");
        }
    }

    static int le32(byte[] b, int p) {
        return (b[p] & 0xFF) | ((b[p + 1] & 0xFF) << 8) | ((b[p + 2] & 0xFF) << 16) | ((b[p + 3] & 0xFF) << 24);
    }

    static byte[] inflate(byte[] b, int off, int csize, int usize) {
        for (boolean nowrap : new boolean[] { true, false }) {
            try {
                Inflater inf = new Inflater(nowrap);
                inf.setInput(b, off, csize);
                byte[] out = new byte[usize];
                int n = inf.inflate(out);
                inf.end();
                if (n == usize)
                    return out;
            } catch (Exception e) {
            }
        }
        return null;
    }
}
