Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384958;
	b=XvumiI8tbJUozwTkD6CUj/SRNXMX6+DqM+pfJweBqMRPcTV/GSnpXd+jYurwkfl5Q8Tz
	 w/pFGpoB+xW2lBoKB7w4J1iQiIFUO2X4V7iYUgktFOup/W5tUtaKFF3wLJexxhGorJZld
	 jjrwoO6uO1DRXirpG0Epsx9Bo5vTKKbmu41wHBct1xBXHWfd5VUwElBIScQi2BMmfRsYK
	 ojnNYa4wko0q+6jhs1esTvgr+GHRdJrYApd/wp7gn7sTucBrfxQNleeUkXKblJZmECbTB
	 iT3sNo9SRYOWH9J21R27H6G1hFLRy6UvOrAMBz6jM+/M64mtBs41X5BTmWyo8lWrOOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
	b=Pzx9VSNtcK/BhS9b+rW3uTgZy5DTV2En0ZP+SCg/xQEPslWkqTMFTBYP0FjQZMJgKuAJ
	 YpUTFKdXYFA5bZXDKrKA5ogNcJbwQ9jig5UPED052q97M8T3g2QjHa2+dfzejYr0pV4fr
	 rQvLTpg0FFFSiQhei8iWpqovrVjnTuf379idW1H+qb6bMK+61R47y3leUK+JQlrMb4mRJ
	 cSa01eKNOwl6OGfrA+oUY5/EtKABy3RjBo/EfiTzS9Sr/hmyqztwRZzQyW15KucL3n7Fz
	 uKUFfqnlh21zGwQznssNEY+FDKT16eNw3rGI6OyIHY0HX94pk+mT5pGRzpuQ8rdKCGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="AH/uMVz0";
	arc=none smtp.remote-ip=209.85.208.70
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B049D606A322
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 11:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B049D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--aliceryhl.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AH/uMVz0
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6bbeb078044so750630a12.1
        for <nova-gpu@lists.linux.dev>; Fri, 04 Dec 2026 03:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384956; x=1796989756; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
        b=AH/uMVz0FcNWMN1JMv7MhvLGpj6zH4vXBUQWrckBmVExWFvm2EHUzFE+fpQ7rygXNz
         1ha4nN0evIpwtSy7HOqkKQnmiF102IU/AlJBLsGFSN0sWt5pO79FHerfyrWFhIc81BqO
         /kA8uUhD2rN8Mu62M535h2oJ5Kcw36jOA6xLceCdFLpmQ2djg4hEj34fK6/eVdF+YeQe
         ZWxRgkwMuiQj+xK8S22/PYeCJUyg/LeA05ozs3gVblyy1mTCjhzPFXf3QYHlwACJsY70
         J3OSMuMR6KaIqxiq50rFd0X2mP18kzP6P60CoqVHEUvrNQzxJzJuoA7IrG2XnnSCnhAt
         +F7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384956; x=1796989756;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qleU6ZaeHuOLv8EzzyKhumqvN9ZdZUwsDL7QJ97SNkc=;
        b=k06Tnp2wXSV/KZhSHE6Wzi+rhZv0FbHDZMo2kQrp392J00OYjWkIcWBk2GC6Rf1p7/
         TL0+umV3amfv3EUNZGc0ts7crbKyWU7XRsLPFX/1gQ5bP2/vz2fnVD05eLZvptXLCKvf
         aa5ZeLTFX1K9jg0NF/q1yO1b7N1d8eyNdtxAA+SxcuheCFd0iysTx8qDwLv63SX4pTuL
         /Ap/kX8JNsOJsa75Vx859XItUsGq4FPSU1IxxXsQUkR5REvzj9i2KlztDUtyay09cheb
         3BlLCUdp0Ht80iWHK/2JXmLrM/wh3bswvJAj4WD9vm9f4p0WdfJek0w4n71d4rZGtXh1
         bA2w==
X-Forwarded-Encrypted: i=1; AL+hErH1zQ9sFyBOQdQnnKsfv6cia1wVS1HoejUhpVanNd2lxpA3w+aU29zKUM+ZwrqBhniKmgYI2viA7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z//0c/46iPvKOZ6fgKTmHzBEY6YPi/uPuSj+YK1XsvhxIrrdn/5
	+b+fTnqiNnFO5M5hALGujNRIOs8UxCNlmZChYyepH4eLSFYTamFOzueWUAcZGER8NshLKOuNTgz
	L2m1wpz/DCjXO0aQ89w==
X-Received: from ejvi3.prod.google.com ([2002:a17:906:4ec3:b0:c51:a9b5:4329])
 (user=aliceryhl job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:86aa:b0:c51:24a3:208 with SMTP id a640c23a62f3a-c5262473941mr116140966b.9.1796384956076;
 Fri, 04 Dec 2026 03:49:16 -0800 (PST)
Date: Fri,  4 Dec 2026 11:49:14 +0000
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204114914.2151379-1-aliceryhl@google.com>
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
From: Alice Ryhl <aliceryhl@google.com>
To: Janne Grunau <j@jannau.net>
Cc: Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	"=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	"=?UTF-8?q?Onur=20=C3=96zkan?=" <work@onurozkan.dev>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Deborah Brouwer <deborah.brouwer@collabora.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
	stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 03, 2026 at 11:14:09AM +0100, Janne Grunau wrote:
> GEM shmem objects imported through gem_prime_import_sg_table wrapping
> drm_gem_shmem_prime_import_sg_table() do not own their SG table.
> SGTableMap::drop() must not free it since it will be freed on exporter
> side once the DMAbuf is not used anymore.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_table()")
> Cc: stable+noautosel@kernel.org # no in-tree users
> Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Janne Grunau <j@jannau.net>

The code change itself looks good to me. Could we also update the
`# Invariants` and doc comments on `Object<T>` and `SGTableMap<T>` to
document imported objects? Something along the lines of:

diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
--- a/rust/kernel/drm/gem/shmem.rs
+++ b/rust/kernel/drm/gem/shmem.rs
@@ -98,6 +98,11 @@
 ///
 /// - `obj` contains a valid initialized `struct drm_gem_shmem_object` for the lifetime of this
 ///   object.
+/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was initialized at import time to a
+///   valid, pinned, DMA-mapped `struct sg_table` that remains valid and unmodified until
+///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in `free_callback`.
+/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is owned by `sgt_res` (initialized
+///   at most once by `SGTableMap::new()` and unmapped/freed when `SGTableMap` is dropped).
 #[repr(C)]
 #[pin_data]
 pub struct Object<T: DriverObject> {
@@ -105,7 +110,8 @@
     obj: Opaque<bindings::drm_gem_shmem_object>,
     /// Parent object that owns this object's DMA reservation object.
     parent_resv_obj: Option<ARef<Object<T>>>,
-    /// Devres object for unmapping any SGTable on driver-unbind.
+    /// Devres object revoking SGTable access on driver-unbind (and unmapping it for non-imported
+    /// objects).
     sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
     #[pin]
     /// Lock for protecting initialization of `sgt_res`.
@@ -582,14 +588,18 @@
 
 /// A reference to a GEM object that is known to have a mapped [`SGTable`].
 ///
-/// This is used by the Rust bindings with [`Devres`] in order to ensure that mappings for SGTables
-/// on GEM shmem objects are revoked on driver-unbind.
+/// This is used by the Rust bindings with [`Devres`] to revoke Rust access to a GEM shmem object's
+/// [`SGTable`] on driver-unbind. For non-imported objects, dropping this value also unmaps and
+/// frees the underlying `struct sg_table`; for PRIME-imported objects, the `dma_buf` attachment
+/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM object is freed.
 ///
 /// # Invariants
 ///
-/// - `self.obj` always points to a valid GEM object.
-/// - This object is proof that `self.obj.owner.sgt_res` has an initialized and valid pointer to an
-///   [`SGTable`].
+/// - `self.obj` always points to a valid [`Object`] for the lifetime of `self`.
+/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initialized, valid `struct sg_table`
+///   that is not modified or freed for the lifetime of `self`.
+/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.as_ref().as_raw_shmem()).sgt`
+///   and is responsible for unmapping and freeing it on drop.
 ///
 /// [`SGTable`]: scatterlist::SGTable
 pub struct SGTableMap<T: DriverObject> {
@@ -616,21 +626,27 @@
         }
         let _lock = DmaResvGuard::new(obj);
 
-        // SAFETY: We acquired the lock needed for calling this function above
-        // and the GEM object is not imported.
+        // SAFETY:
+        // - We acquired the `dma_resv` lock above.
+        // - Per our type invariants, since `!obj.is_imported()`, `self` owns `shmem->sgt` and it
+        //   is valid and initialized.
         unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_shmem()) };
     }
 }
 
 impl<T: DriverObject> SGTableMap<T> {
     fn new(obj: &Object<T>) -> impl Init<Self, Error> {
-        // INVARIANT:
-        // - We call drm_gem_shmem_get_pages_sgt below and check whether or not it succeeds,
-        //   fulfilling the invariant of SGTableMap that the object's `sgt` field is initialized.
         // SAFETY:
         // - `obj` is fully initialized, making this function safe to call.
         from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(obj.as_raw_shmem()) })?;
 
+        // INVARIANT:
+        // - `SGTableMap` is only stored in `obj.sgt_res` (initialized at most once under
+        //   `obj.sgt_lock` and dropped in `free_callback` before `obj` is released), so
+        //   `self.obj` remains valid for the lifetime of `self`.
+        // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for imported objects this reuses
+        //   the pre-populated `sgt` (valid until `drm_gem_shmem_release()`); for non-imported
+        //   objects it allocates and DMA-maps `sgt` exclusively for `self`.
         Ok(Self { obj: obj.into() })
     }
 }

Alice
