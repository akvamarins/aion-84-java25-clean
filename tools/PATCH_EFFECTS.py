#!/usr/bin/env python3
import pathlib
p = pathlib.Path.home() / "Documents/Aion8.4-Clean/AL-Game/src/com/aionemu/gameserver/skillengine/effect/Effects.java"
txt = p.read_text()
old = '@XmlElement(name = "absolutefamepointhealinstant", type = AbsoluteFamePointHealInstantEffect.class) })'
new = '@XmlElement(name = "absolutefamepointhealinstant", type = AbsoluteFamePointHealInstantEffect.class),\n\t@XmlElement(name = "damage", type = DamageEffectConcrete.class) })'
if old in txt:
    txt = txt.replace(old, new)
    p.write_text(txt)
    print("Patched Effects.java")
else:
    print("Old pattern not found, trying alternative")
    # Try with different spacing
    if 'absolutefamepointhealinstant' in txt and 'damage' not in txt:
        txt = txt.replace('AbsoluteFamePointHealInstantEffect.class) })', 'AbsoluteFamePointHealInstantEffect.class),\n\t@XmlElement(name = "damage", type = DamageEffectConcrete.class) })')
        p.write_text(txt)
        print("Patched via fallback")
    else:
        print("Already has damage?", "damage" in txt)
