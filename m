Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796476663;
	b=lFcu1bXG62vvUFBaaceUVzOwhc3WQ75mMAjdYjIcJFEq5/vORJWEOOuKbmDVwSRWHu68
	 miTq5ZjBbr7i6rNAOIIKW8oFnuQQ5tSGPyT7iTD9KNPMRc6pdLix2GjCXyUjYkgRAxGnu
	 hKJS4eH2pvqFfWye6SN1sw9XHUxzLd/FR8LxbcqWwdX1qzOG/0BBdULey2S0617Fi6zHw
	 hbZu92wWBTvDl0zTA1OLjaR1TkiSggsFDrC3MMNpIKWXWdnCnBO5ujEPuKAti5lR0PSq1
	 lvsY6ZeWM+kmkhrcl80M6L5CWu8BeoxmyI80mjhOge4AW+M/UY0YgwwfXyGAxEX7wkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476663;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YfnDW7Pu4vjHJyq89Kf0jTS4CwpS9mLQSw9OWBYfz8w=;
	b=yHKVMYgUAOV5RdXHDq9HfF3PzwEUMF9Fr2SNbSUTFGMXExxWn7xYPfsQBG2sUNhv0lJe
	 IpKDiPM61lx5XY6KtAkxSZQx6xr/l+fTyNbDNGWzpkgs9swPRMfXtlu3EHyglBhsoC3jI
	 H28fTSp/ouPY9YgkpcYuOStENZPVEl22o4qWsFvhJsO+6lR9scoIhHdrIAowZVQ/2JpJJ
	 5HdQ3vjdfSrcqnu9/yGeF3OgPmHaEr9oUsO3S9f7lPONHASo5Go2C6EIU83FvuvNwwBnM
	 1n5hHLvS4WgZ+8hfMzF9dyFRlztoZi5IMN/MKaYGHFu+nm8UtXsxJhOXxlVuMY31vOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=NIPAzIIQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZrKX5uJn;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16AC606A322
	for <nova-gpu@lists.linux.dev>; Sat,  5 Dec 2026 13:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16AC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=NIPAzIIQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZrKX5uJn
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id F2C841D00052
	for <nova-gpu@lists.linux.dev>; Sat,  5 Dec 2026 08:17:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Sat, 05 Dec 2026 08:17:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796476661;
	 x=1796563061; bh=YfnDW7Pu4vjHJyq89Kf0jTS4CwpS9mLQSw9OWBYfz8w=; b=
	NIPAzIIQf2XaLjocMqtNTMNiPNKXSE3S31iVqmhQPPBDlqe28b34hAaq6H2U10do
	AAwP5aF7TKHx0hMZUBTTTHIH5z3njUTIxvBVydqXydG2shEXk4adgPpWKQGUIgC4
	qOVzh+FN588kB95RZws1y6LiVHEx1myGFwIyMwmjpecrSsSgpxo1QvfdKdWoUaZP
	wQ6pYwvZUMy+PTDHCoL0CKZuZjaLare9m80Uq5DQhh2c57L3UM+F+l8pNqA9Qclq
	Xixurv7Ciyw47lbsisFB5r0ZpNSL2XsDYnrtUoAnEgDY1Qa8Q+4jyTAaPxqCHrc5
	dP3y15fjp5slQaAHORpMqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796476661; x=
	1796563061; bh=YfnDW7Pu4vjHJyq89Kf0jTS4CwpS9mLQSw9OWBYfz8w=; b=Z
	rKX5uJnVApWGzXREY5tmepyjw/O7/XSmt6sMbevcC9HHDRZToW8cetzP9XfvqJMb
	EzbV2zmEAYlOS7l9mwz1mHez7CdB8joJy2+jv1M47vxjBhnFzE6h7u72hNrjjhFT
	x2fK52BruQe03MGViDFxGzYDNFkyDFpTSDm5j9gqilyjvTcskuOlpu3pfJ1S1p24
	qhiE4ScYusYOqJawxJ7jPuXH/mA7Zhf9farwtbMyWAw2VZ/KDL4LaccQdDbBTJp7
	epPpfsXPrtQz3CoCwSkgrQREA9tkUxrMavlYVJEn3J1qQNEFtLOIE8xDsU3yucTu
	FHPD4MQcLA+nbmclReGow==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796476661; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PG5vdmEtZ3B1QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm2:rsa-sha256:KLc/XHsxIdRsw2MwZ8EL/mWCCPwPz81qgIYtlIYHCAQ6ZII
	4sO1aorMJDIp7WosgZ456qjsVfkFt++8jv7GR4CosQU0CdwOi0l7MNIjc3uciSa/
	h/6AX+XjRiWwD4M5AAfu4uspP+0VGdMWeCClpKRKG1hmHJyXB4qNCG4onJbR9k/l
	tVoQOSger56ID3juQ0KNC9o0c6chb1KCx3rgXLh+pdlJ7cslzKVQhGsUVjQjKueW
	tLqsRlw/AJ3BX6bK77ja6ttLHHYKkz12Zyp3JmYElCgKuhbdctaQnYVT/JXku6CV
	n4kOmbyjhHjeWFZ7KNmSV/ww64rbWl50fYuOACA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9XzHpGUYlKfmbGuSdmoaot8/RDGPqaSOREIgpsMikZM=:Y1t6V41/Qw7SLCjK5YOB3IAYfnisL9yThldKYdii2Kk=;
X-ME-Sender: <xms:9Q4Ua90Irkrqm5d6Rp6XgbTMEK245hvp4l1baPjZ3D1SPOzlDxVLPQ>
    <xme:9Q4Ua9w2Wde-P3Q4oaYDgfFZuPu72lhqrHsguUAyan2ynQe7Zd8OmtT0PN0AlSRvN
    -11sH8pvTMjti-WT4uLOC_6fnAhl3_86o7h1sRcz__tsv_fyMiyFNgN>
X-ME-Received: <xmr:9Q4Ua9NEdzLrBLTWxbLmePfVF6hOo04WzLY_5IxPL83LK_zkL2U_Fr_RHT-2ohcVb6hVzshqd0Y5T78h2B9-c3ay8DKbPl1Y62iRgg>
X-ME-Proxy-Cause: dmFkZTGFsNOFz9QyJnbyhuQ9FudNOK/rwDdoan9cGk5XlKi4K0iojMLzD/xj0YCKR8lNwZ
    ojhBXiZv2Dg1MFYUktFsSowPz79gY4c/xtsV/0oLWCDoy1Q+Pj7rimR+aSlc5VU3tXjUcW
    /Wd4jj02A6/VlKpVTXaednqY6TaiLcfInjOm05rLlT+X8O0TqWl6OELR25G9j6EJC9hmuF
    kTb4yiHQL82HIuJ8mChzg44ghuYm9mPT4jqgoDFwyuYrB38uoeAmB8UtjMi5FzfYo/I6bi
    n6Ivq2lhVaoWA52nIc3QWlaFpcI/tF7GTYBpEo2r1O6Xg35/GzTtanQ2uM+/4Q75wWdKqV
    c0N2zDbuUy7C6zEgHvUTjwRpMtB0+C1tr0VupfEQWtEhMcDSey3NWnR1OaDQRzrSZpqmaN
    fZewnWjyzVZbf3DiEvov6BSydKJQsLB0Nck53bpQlD3xaorBUObaZ8EljuWk3glMtfWdoL
    EIN6VRKPQ1N0w4sW/03MefVU8KlRjrGTzEa0/c/zW5vi3VZm7vlyiPOgjVWj0FmSun086c
    v/v1ENLINmfliTAx41IER2r6tPCqNkvIobSuiWPYi7B79oK0ZJTBEh2BgMSSGenmwZKT57
    VX9T8qQkZnJ8V4NFzjnzZgWMdYrH3r2ecMTVLw7kJ4BtSEtG+5qWopC33l4w
X-ME-Proxy: <xmx:9Q4Uay7-IiEb07Ca0Hi4qxtPUOaCrkOzZDNbwmaiI3j6n0jBhC1gBw>
    <xmx:9Q4Ua0ficx80ImnD72j4rwjDe6VCWmMZ5TFKxIFfMhs9HSfxAZmNlQ>
    <xmx:9Q4Ua4jGEEqVgqbP-2bdG1hWQ43C6tIs_iHAf7j5MxfF5ClxD_4GfA>
    <xmx:9Q4Ua0MVtq1VdpOE_naRqjuxpZPMDkGmmoZ1qaN8c87gJPEP4-cFbg>
    <xmx:9Q4Ua1ziadUZ6gXqdx5_ixiqMdphYwjHOAnTC3PeUl2r-97vl1WtdPIt>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 08:17:40 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Date: Sat, 05 Dec 2026 14:17:07 +0100
Subject: [PATCH v4 2/5] rust: drm: gem: add an is_imported() accessor
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-rust-drm-gem-shmem-imported-sgt-v4-2-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Janne Grunau <j@jannau.net>, 
 Deborah Brouwer <deborah.brouwer@collabora.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1818; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=ZVRzS724oW6vI4oaTIuJ2qf0TD6fKxd6nQaC1lrRX+k=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmwRvoebo4oPnY65t69kXkd9zp/oPH6m6ROuLJD6wSPG6
 XGj//D7jlIWBjEuBlkxRZYk7ZcdDKtrFGNqH4TBzGFlAhnCwMUpABNxfs3wV8LCmH/LDtvk/H4u
 Nw/7rttfTxv/sf/qmZ+dtdfmXYScMcP/qLRvNS2OkQHCku9nPth2+7HA1/SzK9XL+bvCdMoicoN
 ZAQ==
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

From: Sami Tolvanen <samitolvanen@google.com>

Drivers need to check whether a GEM object is PRIME-imported.

Add BaseObject::is_imported(), wrapping drm_gem_is_imported() through a
C helper shim.

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
Signed-off-by: Janne Grunau <j@jannau.net>
---
 rust/helpers/drm.c         | 6 ++++++
 rust/kernel/drm/gem/mod.rs | 8 ++++++++
 2 files changed, 14 insertions(+)

diff --git a/rust/helpers/drm.c b/rust/helpers/drm.c
index 65f3f22b0e1d..8cf3ca7aeeb2 100644
--- a/rust/helpers/drm.c
+++ b/rust/helpers/drm.c
@@ -16,6 +16,12 @@ __rust_helper void rust_helper_drm_gem_object_put(struct drm_gem_object *obj)
 	drm_gem_object_put(obj);
 }
 
+__rust_helper bool
+rust_helper_drm_gem_is_imported(const struct drm_gem_object *obj)
+{
+	return drm_gem_is_imported(obj);
+}
+
 __rust_helper __u64
 rust_helper_drm_vma_node_offset_addr(struct drm_vma_offset_node *node)
 {
diff --git a/rust/kernel/drm/gem/mod.rs b/rust/kernel/drm/gem/mod.rs
index 123a3896f2a5..3e4f5bfb5d60 100644
--- a/rust/kernel/drm/gem/mod.rs
+++ b/rust/kernel/drm/gem/mod.rs
@@ -210,6 +210,14 @@ fn size(&self) -> usize {
         unsafe { (*self.as_raw()).size }
     }
 
+    /// Returns whether the object's backing buffer is imported from another
+    /// driver.
+    #[inline]
+    fn is_imported(&self) -> bool {
+        // SAFETY: `self.as_raw()` is guaranteed to be a pointer to a valid `struct drm_gem_object`.
+        unsafe { bindings::drm_gem_is_imported(self.as_raw()) }
+    }
+
     /// Creates a new handle for the object associated with a given `File`
     /// (or returns an existing one).
     ///

-- 
2.56.1

