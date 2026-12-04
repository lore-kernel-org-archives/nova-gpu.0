Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796394113;
	b=WJAszMLGnaJ03Xj42Ts1E560rDEXYst9THZZqwedRWQD4vEH4OG/5ptWy9KcM79V/+rv
	 st6rlHdb2NhP5CYxhi9X7/T057DI9HWExRXiTpETGnF6/RUEF08lM4PHhVXZbmvZmtUgC
	 9ia0O9+QMIf53Y0/DklkaOaOzthHRQE0o+e5jTSmCowfkQGXIF4hrHNs0ejFVxQXgbt6P
	 u92zp6FTIv9UcQ91LNG7x2ZvpKWndwZHnCxvQwe36n7PH0KdZVLSCkjWdJK1rroHW/Bho
	 LB8Y8mgZZic5f0RH+xxFJlR9inkCI/bgVVSFTIvS2PKGmeuMPhrTLFKS5CB+AFWzOuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
	b=YtJSk6UX1vyfBBaNSxq05M1xnqEqwBEzoYbiLCCKeNj/dbHEOnXMP34wdQVZYyC7OnTM
	 lOdjPYIQh0dfv8Qw5k/wXuzuj+dx+l/J7VCKgL1hp84tgGVHgKlmPkpFlo1+TLB+jWvcY
	 Fc3/JEtoC7H6jAbus6DKAjaoiCUxB+m/47LvH2pHOdLz9KGcqgoeaWeKa7mbZws4vmCR2
	 M7vJ+CG224hBmEzB3vxUhECO6N/lSU//F9iK/XBiFgebPYOawBdSGQbdeaLc2XhQEPSPF
	 rHi+Pl2/377ElmmU+J/3jxb7MwwQ72b+qONrOhcxR+bNSQv92Z9eI6Icc+X47Ji4OFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oxTkUoiZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CE8B606A32C
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 14:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CE8B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=oxTkUoiZ
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso8941015e9.1
        for <nova-gpu@lists.linux.dev>; Fri, 04 Dec 2026 06:21:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796394111; cv=none;
        d=google.com; s=arc-20260327;
        b=DyUjbqh2lmzHpqvbzGRVQbckvmkKhr6oe8xlNM41Eb3YOOBFNl1BZRNoltNWj8vAM7
         o1r1qqi+qChl7XhBvjij4v/V1QNJKIjEjnzpfIdiLT7qEcAwu8KUyilsjUZiuGP/3Sb/
         PQPHF64nOzKJyL6hWcz0lb+J5f5iqMqShACYIY9FqmDuywKMjAgrBXf5oAundUcvDPtv
         iBGrTe1DRIN5e35vpf0urKvkx3RfZ93Og9xpNt1NIPqxDYYkIRNiZOrTKlfIkmFlKdOr
         4LR4xEV+QaEIo1Nid2JVg+lHPGkRZ82GFbmSifKhQRe2UDd8o6c2byhW+/L2LY8+nBWy
         JV1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
        fh=jcAOH6LQokRMKuD8IVvP+QqknsMHtcIKHX4WNJqwf8U=;
        b=KKGmlDtPwxAbSK6/DQZ21x3mmJ8b0srh0Pz2lxN6lipfIvRwDSlMr8g0pJORoSTyrY
         oc4/5C3aywXU+H+gC97hzkrvkVcmVsdq+ph/W15tirppmrSx9grzwe8ARp2wPAfcHtjF
         BBkYUfg2+HVKwdkNyocICsbqc7VwEU8TF1A52q6IV1X9Jy3M8eu7PhIwaEKD0gl1S6j2
         VC5ujm/m7hjrNd9Q4KJPWXtaNENgsS1FETxW1jdmojqIFmyDSdqAYgv06SSoqcX756cm
         2kFRcojlrRZIxTBD5p9ffehMfVDu4yJEYbuwF9+WVAYjViJLezf1GUqzw/S/QAfooXG9
         NbMg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796394111; x=1796998911; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
        b=oxTkUoiZPddUHbVdZkUcVcf+vu7PKtaBP9x5Ic/RqLeU4E8y4tunlhZfYJb74d+nwD
         QADaeWjgOGuMBbxeFTF72iKr9dCGl/DEtTn7ahqYu8B8idsfRRNM229Bdz9RdKOw3ZHx
         YTZ50FlidTgSiikispYOiRLMm8y2EU4qIXItCRIT/cmjEV3R+hP4YjfMKT7KqPWwXpBX
         1u1ELlNq1wdnyTo5UQfe9VwOCkXRZrasmjcjujvQ8v24fvRa4SrzKkOFisQZs+p0MKKR
         bqV/gStwP2HujPDqb2s8A8aEChOdhbnfdJkDrth3Y4DFbq2/EkxUqbgcH8iuNPBh/qWb
         gJvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394111; x=1796998911;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZJnNEA8B7j3U7qRhGjylwa4C96/pUoSdPsDqc7fsOkI=;
        b=2fznfpxDY/Ux4TUse1QwIFP2zajWI+2YwZxCxM4E1iN1/bZ5mEHm9RfkwfVDcO4xAm
         unzE9f6seoXch6n5Kcogb2rhRvb/yMqwVE208U1Zwr7GcJWmWW7pyy5bI5Ctltuv5ADj
         49SDbYKeFl7LsUIL5wfuEj1lL2VPUusvvJoas3J1UUjCGBySX3A0zCqs4In3uy4/f7hf
         m0KLcuiFmfVPOyltfiRbbB/hHiGvtjAAPdoZ5rOqeiJDceaZ8BLL5B4sfqLKWcsIkCoP
         v+ceF/iEix1nolAwYvapS6BDltJ4GUChAg6CG/RS2OIHruEyW3UTIeOCliJCaH5XOuXj
         xgDg==
X-Forwarded-Encrypted: i=1; AL+hErGCzq3MYb99icuRjlTioxTihW2zrqPHXJSSVDTHe8nMn3/x/dFCbFY+FrcWccz795xKIGJPR+YrZA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/DKyngjok3BaskOhRK/ptXVr9i12bwFBpfwBftmp3iGFt4d3nU
	p292C85xjw8BsdOrlHQwVZBX+mCgjOMJYrGvAynIzLLH90mmlpCPNextdnwQViWpeIIUY7guQw/
	CeIEzZ3ok34ZtAVT9u0WeWJEsM7bx2DgLtxbeuNmr
X-Gm-Gg: AZFdTZehPKv5g656fJ/0e0i6UXh2g6N0LaQ4lhTHX/AF4rsalcRlnSut+w6S2cvonoJ
	FMZuMkGVElvB7aWhf21Ufoob94bF7mmmu+54CyiqwFdOorClxZRWhLflTKnA7xWo8QKDOe1nCYI
	2kvcdpZAFuo1WIAiQNsubd85KfdCBVTwBVtFz4qaZCLSfp5x+LH9Dr44hbcyvTG1HLlKo3CtWKX
	+bfviPZRpQoBENvLtv0T0p1/91oL0u9u+aUcvNJREMAj/SMt5SdX7AHr3uFt7j5qFOCv1sGO8bi
	Gmv0gQeT+5A2ypMbN4vteW17S0aadML78Sj/vwtMtncDNDwhYgRpCetOPzrEX2ZcfpX+XGDJ0un
	zWgfScmwKDTRx19mgv0JpdJNNIy2hfG1GJmlOWMhYeZ3Jmd4FTyWi8SsBvCk+Edfl1E8EysGYHc
	i46pb72VgFMW81Bp8vXtV+5rjEYwyhpqAhynhvUom/fNQ=
X-Received: by 2002:a05:600c:800e:b0:4ba:6d8:dfad with SMTP id
 5b1f17b1804b1-4bbeb8cb08emr39599935e9.14.1796394110211; Fri, 04 Dec 2026
 06:21:50 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-5-8ca393e83e20@jannau.net>
 <20261204114914.2151379-1-aliceryhl@google.com> <20261204135108.GB6047@robin.jannau.net>
In-Reply-To: <20261204135108.GB6047@robin.jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 15:21:36 +0100
X-Gm-Features: Aa3M54qfrxRl2xKeEciQPPGgdkLyfNfyb560x4_qLht08bDrXKd3X2DXzFA7a-U
Message-ID: <CAH5fLghyVRNdR2eTVYKt+YPnPHK416pytfLSGSdF2NUYd4GmLQ@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] rust: drm: gem: shmem: Do not free SG table of
 imported objects
To: Janne Grunau <j@jannau.net>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Deborah Brouwer <deborah.brouwer@collabora.com>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
	stable+noautosel@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:51=E2=80=AFPM Janne Grunau <j@jannau.net> wrote:
>
> On Fri, Dec 04, 2026 at 11:49:14AM +0000, Alice Ryhl wrote:
> > On Thu, Dec 03, 2026 at 11:14:09AM +0100, Janne Grunau wrote:
> > > GEM shmem objects imported through gem_prime_import_sg_table wrapping
> > > drm_gem_shmem_prime_import_sg_table() do not own their SG table.
> > > SGTableMap::drop() must not free it since it will be freed on exporte=
r
> > > side once the DMAbuf is not used anymore.
> > >
> > > Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> > > Fixes: 616c229ab010 ("rust: drm: gem: Introduce shmem::Object::sg_tab=
le()")
> > > Cc: stable+noautosel@kernel.org # no in-tree users
> > > Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> > > Signed-off-by: Janne Grunau <j@jannau.net>
> >
> > The code change itself looks good to me. Could we also update the
> > `# Invariants` and doc comments on `Object<T>` and `SGTableMap<T>` to
> > document imported objects? Something along the lines of:
>
> yes, thanks for the suggested changes.
>
> > diff --git a/rust/kernel/drm/gem/shmem.rs b/rust/kernel/drm/gem/shmem.r=
s
> > --- a/rust/kernel/drm/gem/shmem.rs
> > +++ b/rust/kernel/drm/gem/shmem.rs
> > @@ -98,6 +98,11 @@
> >  ///
> >  /// - `obj` contains a valid initialized `struct drm_gem_shmem_object`=
 for the lifetime of this
> >  ///   object.
> > +/// - If `self.is_imported()` is true, `(*self.obj.get()).sgt` was ini=
tialized at import time to a
> > +///   valid, pinned, DMA-mapped `struct sg_table` that remains valid a=
nd unmodified until
> > +///   `drm_gem_shmem_release()` tears down the `dma_buf` attachment in=
 `free_callback`.
> > +/// - If `self.is_imported()` is false, `(*self.obj.get()).sgt` is own=
ed by `sgt_res` (initialized
> > +///   at most once by `SGTableMap::new()` and unmapped/freed when `SGT=
ableMap` is dropped).
> >  #[repr(C)]
> >  #[pin_data]
> >  pub struct Object<T: DriverObject> {
> > @@ -105,7 +110,8 @@
> >      obj: Opaque<bindings::drm_gem_shmem_object>,
> >      /// Parent object that owns this object's DMA reservation object.
> >      parent_resv_obj: Option<ARef<Object<T>>>,
> > -    /// Devres object for unmapping any SGTable on driver-unbind.
> > +    /// Devres object revoking SGTable access on driver-unbind (and un=
mapping it for non-imported
> > +    /// objects).
> >      sgt_res: ManuallyDrop<SetOnce<Devres<SGTableMap<T>>>>,
> >      #[pin]
> >      /// Lock for protecting initialization of `sgt_res`.
> > @@ -582,14 +588,18 @@
> >
> >  /// A reference to a GEM object that is known to have a mapped [`SGTab=
le`].
> >  ///
> > -/// This is used by the Rust bindings with [`Devres`] in order to ensu=
re that mappings for SGTables
> > -/// on GEM shmem objects are revoked on driver-unbind.
> > +/// This is used by the Rust bindings with [`Devres`] to revoke Rust a=
ccess to a GEM shmem object's
> > +/// [`SGTable`] on driver-unbind. For non-imported objects, dropping t=
his value also unmaps and
> > +/// frees the underlying `struct sg_table`; for PRIME-imported objects=
, the `dma_buf` attachment
> > +/// mapping is torn down by `drm_prime_gem_destroy()` when the GEM obj=
ect is freed.
> >  ///
> >  /// # Invariants
> >  ///
> > -/// - `self.obj` always points to a valid GEM object.
> > -/// - This object is proof that `self.obj.owner.sgt_res` has an initia=
lized and valid pointer to an
> > -///   [`SGTable`].
> > +/// - `self.obj` always points to a valid [`Object`] for the lifetime =
of `self`.
> > +/// - `(*self.obj.as_ref().as_raw_shmem()).sgt` points to an initializ=
ed, valid `struct sg_table`
> > +///   that is not modified or freed for the lifetime of `self`.
> > +/// - If `!self.obj.as_ref().is_imported()`, `self` owns `(*self.obj.a=
s_ref().as_raw_shmem()).sgt`
> > +///   and is responsible for unmapping and freeing it on drop.
> >  ///
> >  /// [`SGTable`]: scatterlist::SGTable
> >  pub struct SGTableMap<T: DriverObject> {
> > @@ -616,21 +626,27 @@
> >          }
> >          let _lock =3D DmaResvGuard::new(obj);
> >
> > -        // SAFETY: We acquired the lock needed for calling this functi=
on above
> > -        // and the GEM object is not imported.
> > +        // SAFETY:
> > +        // - We acquired the `dma_resv` lock above.
> > +        // - Per our type invariants, since `!obj.is_imported()`, `sel=
f` owns `shmem->sgt` and it
> > +        //   is valid and initialized.
> >          unsafe { bindings::__drm_gem_shmem_free_sgt_locked(obj.as_raw_=
shmem()) };
> >      }
> >  }
> >
> >  impl<T: DriverObject> SGTableMap<T> {
> >      fn new(obj: &Object<T>) -> impl Init<Self, Error> {
> > -        // INVARIANT:
> > -        // - We call drm_gem_shmem_get_pages_sgt below and check wheth=
er or not it succeeds,
> > -        //   fulfilling the invariant of SGTableMap that the object's =
`sgt` field is initialized.
> >          // SAFETY:
> >          // - `obj` is fully initialized, making this function safe to =
call.
> >          from_err_ptr(unsafe { bindings::drm_gem_shmem_get_pages_sgt(ob=
j.as_raw_shmem()) })?;
> >
> > +        // INVARIANT:
> > +        // - `SGTableMap` is only stored in `obj.sgt_res` (initialized=
 at most once under
> > +        //   `obj.sgt_lock` and dropped in `free_callback` before `obj=
` is released), so
> > +        //   `self.obj` remains valid for the lifetime of `self`.
> > +        // - `drm_gem_shmem_get_pages_sgt()` succeeded above: for impo=
rted objects this reuses
> > +        //   the pre-populated `sgt` (valid until `drm_gem_shmem_relea=
se()`); for non-imported
> > +        //   objects it allocates and DMA-maps `sgt` exclusively for `=
self`.
> >          Ok(Self { obj: obj.into() })
> >      }
> >  }
>
> The changes look good. If you want to apply them as separate commit:
>
> Reviewed-by: Janne Grunau <j@jannau.net>
>
> or I can fold them into the relevant changes and send a new version.

I think it's a bit big of a change to make on apply, so I'd appreciate
a new version.

Alice
