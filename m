Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201658;
	b=jBC13Z4nS8vcDzjXExhSzKNd9TCQBGD7SU/jA2FGU0By7sHtvRAjsw/Kv5RzMoUT+zY0
	 DL9NGk7WZkcGTNn8c1ulgibGWa0Fn84Iw1vmPWMt4IU9SJbywSVf9eBSYscqlWUKFJ/r2
	 gfSXWMFwc9UseuIvU+kWcBwvmhImIZ8tAFc9+0HRVqjpI20DJKjwgWfRyjHUi11Inkupv
	 T7qPkr1YBVOs9C3oSsgpNhZ98wUyP08ia0Jlr3Rc0u6Dav0/jjhCs8T4AmAdrObny82Yl
	 6qYIposiJmLYpiRlMnbH0dpS9FfVjnAh/TkBsPocCoakZzJZLZqIDJG2Om823LOh0yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
	b=B1RboStnzB2EANeefhelDppuS2B2MKPyCCK9DzGnjlsWPKHfb8ck/CJhbrg0MfLH0jf6
	 XwW+XoWRqLEUaAfqpJWRiw+LCnZAlwgyikSGTtdxA8pYN0adnNdQVmjPvvg4mLXP+lv04
	 Fi/mdv2awTDAcXrfS0b+SjV5Kj9u49XM3OJwXi3EPTn11qS6TtZKPLHtFv8GLrVatYs0L
	 3/DJebjZvPstHS7tl8+8Jwc07Ntv39jYpRbjYe6VI7RA5fEQi3KFkNfphBVsbVGWn4bkK
	 YGwZQfwCwYVwNu51ujSH/aq6DuptfOSDxIxDVKqNc4ZAvCJ6Q/eOVYL+UFvFMQCeesA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ro2D5DSF;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F07606A68E
	for <nova-gpu@lists.linux.dev>; Wed,  2 Dec 2026 08:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F07606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ro2D5DSF
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c15ccd7fb5so8216273e87.2
        for <nova-gpu@lists.linux.dev>; Wed, 02 Dec 2026 00:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796201649; x=1796806449; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
        b=Ro2D5DSFmSywLxRxDAnEZX1VijzWlblEXNIPIAd9LT+V4zXEroA2TomixP3UDxunpw
         cqwwKZ7VQaC4dBFdIAVRNHk99OMrr1kCUu7zI5yk3YmMZzNJpEhTQ+bQN7sEqbkSRwoM
         ASxT+jgAc110qtKweKubAK5x5Bsob4mPxSjmFFUmP7JLxV5Zt+mO5CjiRUp2fYDirJIR
         PdsRhBfPkVNJMrbDwE2XX91a1PoynUVaE3P5sIvV82eD2qFr6FRHJRev7CsrF/QktyEG
         gDECTv099X32opCWNOE0cHSYT0uq+RRSngY6y0T9IKTYehByrOxwML2oMhPzezoc7euS
         DRsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796201649; x=1796806449;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHqKcgd0VAJS1DMSMuafhi49E1an8KamiHHHtcb8yVk=;
        b=20nrJUBhjKaeF+G/0qXs0Yvg0Vrk3Jv3zdUUeResanC+dMtjNfVfgSCbI3+H/jgX16
         P4atOykkpAPZh1oDIV4pcjT7VUlr8phks5aTBJlXCNtcCx7TX0omOdWXOCtMhbvf1MA4
         vHCKkWXfxV6xhxurAKhQ1dEpEnu1oM3U5sDPMmiY0BMwbTXIiFxqULaxzo/7MaQOXhXW
         fRvyIKunpDfDAt9cbD9T8EbW2zObeQzYQO6Ukc9HZ3z5DNP54I8f6zOGHAw0JQi76g8E
         md6hMsOMQzUG5GyQNs878TwEae6XaGQOBhla5sMYV7xWdohjO+Ctk9QtiPfnuUfQJhsG
         /yPA==
X-Forwarded-Encrypted: i=1; AL+hErFvgBauulBf1DJGISEvlRw13Xhp0bzA2z/MswmmqAgWWc/57L2bUe9GEy0ChkbXCAD3Vl54Ao0EdQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/TkxI1dEMTDqnDYU/wbjp3AktW1uLbylcLYVUzDKDJJTAwgW82
	OnDpNsert7GvFS3CXQcOL96V2NB+pdF+C11QdIouCmTtM2VSXseBhLnk
X-Gm-Gg: AZFdTZfMWrcvIw1cuZvWAZmwEH1wGJpESkwdZJoP7io/ryr/O+gDDXUmcBhoyayjEo/
	cJPGxmfD9FXAd8aht3W4r3ROZ6G6w4Pu3rJOlzetWF/Pda+VJ0QWIyx5w5qRkbW/H7XNrQEbmTb
	CR7noNX/Nz5XHqZ+Kt2yK5i2OTbfo3v4tVWsMiJlGCzOQq64tGnNPzFmarKmTeABgQZ4A/ChEUq
	a5Qy8Kb1BzXS4bkXHm4o5Q52rFmxX8bjblXgHlPLIjl7Q0IILm6Nu2pxFe93FgnXJubJ46PMsr2
	yejeVgvztTu6GKKe51oDRY5TxYK9fHtyWDGOHu9XU+sU/0KMdNBopnOmm5whv2+8aiL/ZPXgm6H
	rbYGFUSNna83GlEH2FDrgwRM+Rx/b8hkPPDMeCLjRyfbzijDp4XdC+u7vnhxtT+cRP5gszr2AA2
	au3gVhQ+ImuTVb6La/Cf3JAFtIunIJXlqZJ7DYKtT80JcICrSXVqM+aTzZbx5QvQ8MuHvx26SMu
	01RpM/l9ot/D8YbfG1z/f7HJM7uIWkhO9wj3UgCUCDf1V1CpCacCeu8vi18l/BWzrOrMDDCHZ5a
	7bXCgmEQBnXW/1N1s2UwnAuFMPYR0hKgPvxo
X-Received: by 2002:ac2:4c4d:0:b0:5c1:4cb1:f5b with SMTP id 2adb3069b0e04-5c1bc66329emr13820730e87.1.1796201649107;
        Wed, 02 Dec 2026 00:54:09 -0800 (PST)
Received: from archlinux ([194.28.181.64])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff6e32sm9476821e87.17.2026.12.02.00.54.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:54:08 -0800 (PST)
From: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
To: rust-for-linux@vger.kernel.org,
	nova-gpu@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org,
	Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>
Subject: [PATCH] gpu: nova-core: firmware: use ENODATA for empty TLV values
Date: Wed,  2 Dec 2026 10:53:52 +0200
Message-ID: <20261202085352.74465-1-mbkchelofficialdev@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Tlv::get_bytes() returns EINVAL when a tag is present but its
value is empty, with a TODO to use ENODATA once available.

ENODATA is now defined in rust/kernel/error.rs, so return it instead
and update the doc comment accordingly.

Signed-off-by: Ivan Tverdokhleb <mbkchelofficialdev@gmail.com>
---
Based on next-20261118. Build-tested on x86_64 with CONFIG_RUST=y and
CONFIG_NOVA_CORE=y; not tested at runtime.

 drivers/gpu/nova-core/firmware/tlv.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/nova-core/firmware/tlv.rs b/drivers/gpu/nova-core/firmware/tlv.rs
index 7b879f13a..cb58b1ede 100644
--- a/drivers/gpu/nova-core/firmware/tlv.rs
+++ b/drivers/gpu/nova-core/firmware/tlv.rs
@@ -200,13 +200,13 @@ fn iter(&self) -> TlvIter<'_, 'a> {
 
     /// Return a slice of bytes.
     ///
-    /// Returns `EINVAL` if the value is empty.
+    /// Returns `ENODATA` if the value is empty.
     pub(crate) fn get_bytes(&self, tag: &[u8; 4]) -> Result<&'a [u8]> {
         let tlv = self.find(tag)?;
 
         // Treat empty value as an error, to avoid trying to parse nothing.
         if tlv.value.is_empty() {
-            return Err(EINVAL); // TODO: Use ENODATA once available.
+            return Err(ENODATA);
         }
 
         Ok(tlv.value)
-- 
2.56.1

