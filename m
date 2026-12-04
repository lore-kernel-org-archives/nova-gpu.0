Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392282;
	b=sOBpuWoQCUmqEmS+hXqvRgJS5Zpc4ewTEPxti6PL0CsXAmuk7SGGVgVntZrQVuaXUWZG
	 JrKn9uN0kM0hiR91cok2uGXDR4d9/WI/3Pv0dLv8xJznW4SXei6t8UPuyMbMz8VfWlh39
	 Mka2v/jqLB3OnjeshDEdHh11L8BB2HzQMw6cf/nNOHXPy2pz0XglwZRNOci6AQFj/h176
	 kqIb1TSoXU6Jhzz3qN0R3ydER0a+yckxv28FxvxcfAZ6MJZeLrFzxlA9gl6WvAiyqi1Xd
	 dmlGwoZZXsZ+12fdoDxP2X7YJ2Q0fpkUhGKvJD2lS2GYQUFmpls3JUySV8V9zUmKIyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392282;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=VqWZCo5hZTNYGL+EOZUOrNQ0NXQjCfs7XZXjTqsv5dk=;
	b=UF2lDhKlm7fhRi5ovO7DmofgEyKwbhG+L3Fc2D3sEDFm1yAtkC0OSgfD2ifB6IkH/Cta
	 dHkUXxKR2putpN8BRxRK2pCBmXkZ+rPUj4SM1jAUeS64T46BCMeUMLoNn8p6GZ8Dhbq6z
	 VrIn3olJfaIqaaGiCkDTQtur+f/HWPOqN1RQ1908Ud5Hdiz7vNEMgqphgYDjnFQrvsY38
	 LMDyFWzD8a8eye9QuuhGHlG6w1HIbJDnwyOjPR4FSGp1ihC4QWRRtnMLEZamfvITOyMaf
	 pyVV46Zm3IKvoC/vdWaS+SuEOytacejNtzWkz7FYgbVxNQ28GvuODYNN0hBehW1zzDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=hM1Z2xQi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FqNIUy0y;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88867606A683
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 13:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88867606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=hM1Z2xQi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FqNIUy0y
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 222A97A01A7
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 08:51:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 04 Dec 2026 08:51:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796392272; x=1796478672; bh=VqWZCo5hZT
	NYGL+EOZUOrNQ0NXQjCfs7XZXjTqsv5dk=; b=hM1Z2xQiBOlZYFmE0HUL9MuIC/
	ad5hRxN1CEZDbTgmtpns9Hw6CvDHPSf737aaaAElN9+GQU4GnjRm6Ie8+rq7NbO3
	n74odb/C4hT2UH+wPxv0CtSY+MTPlQKQe15v0hfwEOyupp1Se6xJCzzp9wUVsGT7
	4VJhzBA/HWZ+LjEvOEeLeVUr4gf9Twa8sBRWlmKAVrONq7+D8W06hcv1O88vP6Oo
	ggtjvXFBzgMpZ7Od992PZRT/qf1pB4Ewdpd1YN+qoTBVjNYYK504oNq+7JjzWCiY
	DnKCuE4d8tvAZiEAh5o93scJQxUm2LIhQ716UuJLjpiIhEgtGiUtg1DZLlZA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796392272; x=1796478672; bh=VqWZCo5hZTNYGL+EOZUOrNQ0NXQjCfs7XZX
	jTqsv5dk=; b=FqNIUy0yu5iLATdNRdpBdnv8MGegOZ/TQrqJf6qX32XXllpjyLM
	r5Y7/ykIVV7k/emk1dpH8Cge6LJ8MFUXUpbZOclDjoZyVBfWza62LQwAv+fqM2KK
	hYZ2XNOWnlTx5aknZD9L7VDcYloiqPDyti7aBWM3Dvw8cU+K2aNyKgTuMXTVgqLe
	bl8rDGntxSUbNZNn5Sv6IOlVeMtW7UVVLo/lX9YKRIzGmMLQfpyM5S3vDSd2Koyd
	l4YONZnnRAgNx37n/t5J2cZmZQlM6WXA1i9PAcdV68urpsdb4gouJN5j2IaptrT1
	qWdhgHeirxPyyckuC9CPzW/q0ogRV/7WxVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796392272; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=;
	rt=PG5vdmEtZ3B1QGxpc3RzLmxpbnV4LmRldj4=;
	s=fm2:rsa-sha256:eGizXugZgoxfCI/qTOKXbQHJGquxXFQzOsJ9SkFKIkGQ9ZG
	hBwCaVRtXx0OzwKgr4DdNy2VGNM0miEil4+q3Lw0qDlZYrIrF4svy8BB/RCyBQw3
	pugYT3K6CycpgEp/trUJTalmWgqqyWROzpbFExkjutkE2Bj4F6G1gOnQp/NdNi78
	PJGFdRsO1A/S45xgP95II2i3dUhin0ybdUgxdOoTZA1xeRV6lOHXzd4DyzBboO3z
	hLO+6IrT4WV4q0CKxxxQILW/z38XCwF69zOluHouk9l+82TeCA6B+yZN9LY4QauC
	WzZogJDykSLqZw2kE39s7+tpMoGUJMHrrwAASKA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:cLQIVLKIkN8lWFpvutzCf8ySbeMNJ9onGXxmB8vZhBg=:bW+4lRfb2H8dnISabCTgle9j/8XKM1/LYU7D8Y6WPLI=;
X-ME-Sender: <xms:T8USawCBAaXp0g-tnOdVkk0cb7LGXC4NC_mpEwNm91XqNfB1-QFHSw>
    <xme:T8USazmkOm-fntMMTYOriQFprFut-0KYxeLniIRjBDwGWkVtpwrMQghWPQtf60StD
    1n9HZpPW0eoaH3Hl2Z4Bb5_miP5nO0PqcTfoKSZRknCKwSwoOBGmZ4>
X-ME-Received: <xmr:T8USa2j3lhRI9OBYRMbGRaa15MDQRaVXJSnk6MMWMzPofTG8hQj10CQHmpuWERc0dcViNjcTD1GWoOeezWQZc3UnE6psXe1PnwI>
X-ME-Proxy-Cause: dmFkZTFoGpsI5dgSndCGQcSCqd2arg3d/miw+b6q7ItOmypR7EA9UN7PS/ZHhonbCntFP2
    alMD00dhEvgpGw3JFf8d5+eFqWmXUdqLCDE54nxdTs4JGuMZ4HcPe+EhX8tHeY4yZDl3/R
    IJBbDrOaJZvjLdYFR7ST1EsXkVTVJNM7p55iPTfsY3sYqtQaf2AkFMbpN8oHRbfE6I6k0Q
    RYhpaLn9O0XZvmIjTZIEnSlylbHDMtKjjrHoKfIo8TbVddlXTQz4L6VB42EQx/06g4bMMN
    wdYoEO9SCoPFMb8Ud6/W09/+gPMLNApyL1Uw82H3HfsX2QVDSfev0D0tErpuEZnGTGnwnV
    uncdtH0b9EielyULQVxOBJqtqx9mj5qjlRb3hC+3x8grhLj2eE3yBVhQ4hP6M0unctdi/D
    hWptCnn7LBSQflM+N52X0svQoNrQW+LNmEnVZwH50K/+0qjZ+iUljzNz3fd2P2s1o30lfQ
    Nn3+35n0P6ufAnGqRU1lj1yE4U/Pqhwkwv045j9D2w8EReisXfQpGdUqM8bZqcJ9NI03Tn
    CC2J+zChio4Z7oQDToTTdfUgcH28S5exusLdxWIm6A71JdN8+bAtoJNqySyfm6p02oChMD
    MIImBtNQDG9jeigsccqkvjNgmpuz+uVKI5E8CaCYxJweaSCMnTI8YKxgAGIA
X-ME-Proxy: <xmx:T8USa0cNSf3MXlfnhfadjgWBhLVdVRg88mUpTCKwSbLKf63EMl_PGg>
    <xmx:T8USa-AszWd6HuACfnAaDlJ_c72oLcFrhbvhv4PYd3cHljVu2oD7lA>
    <xmx:T8USaw70cZGlOl7CO_eOOVbZsIMKeqrs1sKBT64Qz1BigPCxRvVB_Q>
    <xmx:T8USazzWdZpRDQzqWsEAXFax9eFBKVam6tQd82yTv0Re4l3HXYy1JQ>
    <xmx:UMUSa9TltM_1jj99GCP9oRrj-IqaNOOFDV5E-I2_Wn2nqobkPMy56_qO>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 08:51:10 -0500 (EST)
Date: Fri, 4 Dec 2026 14:51:08 +0100
From: Janne Grunau <j@jannau.net>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Sami Tolvanen <samitolvanen@google.com>,
	Lyude Paul <lyude@redhat.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Deborah Brouwer <deborah.brouwer@collabora.com>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev,
	stable+noautosel@kernel.org
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
Message-ID: <20261204135108.GB6047@robin.jannau.net>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
 <20261204114914.2151379-1-aliceryhl@google.com>
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204114914.2151379-1-aliceryhl@google.com>

On Fri, Dec 04, 2026 at 11:49:14AM +0000, Alice Ryhl wrote:
> On Thu, Dec 03, 2026 at 11:14:09AM +0100, Janne Grunau wrote:
> > GEM shmem objects imported through gem_prime_import_sg_table wrapping
> > drm_gem_shmem_prime_import_sg_table() do not own their SG table.
> > SGTableMap::drop() must not free it since it will be freed on exporter
> > side once the DMAbuf is not used anymore.
> >
> > Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> > Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_table()")
> > Cc: stable+noautosel@kernel.org # no in-tree users
> > Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> > Signed-off-by: Janne Grunau <j@jannau.net>
> 
> The code change itself looks good to me. Could we also update the
> `# Invariants` and doc comments on `Object<T>` and `SGTableMap<T>` to
> document imported objects? Something along the lines of:

yes, thanks for the suggested changes.

> diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.rs
> --- a/rust/kernel/drm/gem/shmem.rs
> +++ b/rust/kernel/drm/gem/shmem.rs
> @@ -98,6 +98,11 @@
>  ///
>  /// - `obj` contains a valid initialized `struct drm_gem_shmem_object` for the lifetime of this
>  ///   object.
> +/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was initialized at import time to a
> +///   valid, pinned, DMA-mapped `struct sg_table` that remains valid and unmodified until
> +///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in `free_callback`.
> +/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is owned by `sgt_res` (initialized
> +///   at most once by `SGTableMap::new()` and unmapped/freed when `SGTableMap` is dropped).
>  #[repr(C)]
>  #[pin_data]
>  pub struct Object<T: DriverObject> {
> @@ -105,7 +110,8 @@
>      obj: Opaque<bindings::drm_gem_shmem_object>,
>      /// Parent object that owns this object's DMA reservation object.
>      parent_resv_obj: Option<ARef<Object<T>>>,
> -    /// Devres object for unmapping any SGTable on driver-unbind.
> +    /// Devres object revoking SGTable access on driver-unbind (and unmapping it for non-imported
> +    /// objects).
>      sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
>      #[pin]
>      /// Lock for protecting initialization of `sgt_res`.
> @@ -582,14 +588,18 @@
>  
>  /// A reference to a GEM object that is known to have a mapped [`SGTable`].
>  ///
> -/// This is used by the Rust bindings with [`Devres`] in order to ensure that mappings for SGTables
> -/// on GEM shmem objects are revoked on driver-unbind.
> +/// This is used by the Rust bindings with [`Devres`] to revoke Rust access to a GEM shmem object's
> +/// [`SGTable`] on driver-unbind. For non-imported objects, dropping this value also unmaps and
> +/// frees the underlying `struct sg_table`; for PRIME-imported objects, the `dma_buf` attachment
> +/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM object is freed.
>  ///
>  /// # Invariants
>  ///
> -/// - `self.obj` always points to a valid GEM object.
> -/// - This object is proof that `self.obj.owner.sgt_res` has an initialized and valid pointer to an
> -///   [`SGTable`].
> +/// - `self.obj` always points to a valid [`Object`] for the lifetime of `self`.
> +/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initialized, valid `struct sg_table`
> +///   that is not modified or freed for the lifetime of `self`.
> +/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.as_ref().as_raw_shmem()).sgt`
> +///   and is responsible for unmapping and freeing it on drop.
>  ///
>  /// [`SGTable`]: scatterlist::SGTable
>  pub struct SGTableMap<T: DriverObject> {
> @@ -616,21 +626,27 @@
>          }
>          let _lock = DmaResvGuard::new(obj);
>  
> -        // SAFETY: We acquired the lock needed for calling this function above
> -        // and the GEM object is not imported.
> +        // SAFETY:
> +        // - We acquired the `dma_resv` lock above.
> +        // - Per our type invariants, since `!obj.is_imported()`, `self` owns `shmem->sgt` and it
> +        //   is valid and initialized.
>          unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_shmem()) };
>      }
>  }
>  
>  impl<T: DriverObject> SGTableMap<T> {
>      fn new(obj: &Object<T>) -> impl Init<Self, Error> {
> -        // INVARIANT:
> -        // - We call drm_gem_shmem_get_pages_sgt below and check whether or not it succeeds,
> -        //   fulfilling the invariant of SGTableMap that the object's `sgt` field is initialized.
>          // SAFETY:
>          // - `obj` is fully initialized, making this function safe to call.
>          from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(obj.as_raw_shmem()) })?;
>  
> +        // INVARIANT:
> +        // - `SGTableMap` is only stored in `obj.sgt_res` (initialized at most once under
> +        //   `obj.sgt_lock` and dropped in `free_callback` before `obj` is released), so
> +        //   `self.obj` remains valid for the lifetime of `self`.
> +        // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for imported objects this reuses
> +        //   the pre-populated `sgt` (valid until `drm_gem_shmem_release()`); for non-imported
> +        //   objects it allocates and DMA-maps `sgt` exclusively for `self`.
>          Ok(Self { obj: obj.into() })
>      }
>  }

The changes look good. If you want to apply them as separate commit:

Reviewed-by: Janne Grunau <j@jannau.net>

or I can fold them into the relevant changes and send a new version.

Janne
