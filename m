Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384607;
	b=BlgutaJ2TNaJI6kQskTBj2we+7liCKJXlh5xUaWpZGWfdUFijQ6HC2uXIElirYtyEi58
	 Obbep/2lIc8PsFSPh1K8bpLLlIqlC/3ZXlIzaOaCKWc0/uZyX/6eKPyXie8K3++1Xazzm
	 FQ+7jcv+JNvZ2IuOrOVV4ppUXQcwBdtcgAwIbiWEoskW2rEvSAAZNwswP51qhBtXf2SOi
	 2MtTQDEzuQnldnelCN8823Ic0k7q3wYJlYBgLWo11tUEQM8ORSqj154QhbmR7BxQGoONr
	 hC0PmzmW+xpeMgxWywM1R//vYEUVhuRNP+FgQBNGZAV8p6Kd4Tt+S6NOmRAmu+5+cbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
	b=0AVzWrvKrtCK/Kx96QRvIKNOuqwIZUNSpzhGnAvnNKdXIQYtNuP55ymZRBCrLGxw+F82
	 Zo69fNYcT9q+WXqJ6j76In64BMtnBCRjWfoEL1AD1wAiND/qYTkU6VTyCXX1KudvV/lxx
	 sS5i8cVa2cjzi5lSdbTRjaTKCkPseXc3N1UgALEywqLILrt0+wII8v3YEwq2/pMgirKwf
	 uJA8+Ao2VsjGyww+zBFISg9lwJvP/NrI4QnpM9CKg2rhDjMakKZT0lBuHPtDGjo5sEtsQ
	 mul/OXefHQ3Z5XR/Lt7HER2Scy68Bbq2xNnAOiQVIwa30hGqFYiZy1i1nRy/0OQF10w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bu2Kq0tP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C07D0606A32C
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C07D0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bu2Kq0tP
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so7229285e9.2
        for <nova-gpu@lists.linux.dev>; Fri, 04 Dec 2026 03:43:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796384605; cv=none;
        d=google.com; s=arc-20260327;
        b=czqFvUGW9lN+dDp0Al/edDSep/4rWdztlb17NenCxTp+KEFVYxSZQjX9s//TnzUmEg
         7Y9jeh/cercyAoYAZoMMF/1MdLQ9ccJYDyyVp0y3C4W8MwHW6aGTDKmVvlz2VQOknWBU
         rK15ViabQCfd9f2lebtwndaVNDjwotOV/NMdNuChO1qgc4INRU2jnFqmRHwdBT2FyHBZ
         wa9gRAOwzBvIwBptOFYWHn18pWuNUZiJ/m5rtLi41Tf7u4TJ+ffP4y+iW2tlSmPhLhTb
         XiCODmt6WOLtDmaoYc3zOE1Dzdi3xLwpRlmNYNWvc0Gt4A3LX4K0Kwz1ni9n0W/rKYrO
         W/6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        fh=aO31ElgfGSCTezu2ffQkU3cYNGBLaxU9MKJsNC4FkTM=;
        b=kk4VB6PwXTOFNrjr/vMllnpn5zacLnGh1eIOEG3U0TEksMCVhqexrnXLxozYKIW1wD
         Vax1/OJ3ewtNGCHNlmqnvbCduahNmP4QTvFXqdOqqSi2Dg1XBTVOvF6v8zeHsOmHEmHE
         MFan6T9PTeDEAubuX9r+j8cxjzj3Ewa3GLmxabMaD8TAn5D9uu/imftJrOfhCZ9qWpt6
         6cP51oNPWYrGmn0D6Uu4nU/Zal6tv3QyGswdxZp/3nx2XnaaCT0XNKn0Ocls/Db9vLCm
         3cN40+bg9SbhryBLdmsYwrYmVOKjvwWZHfpDNTZitqf9VHeLIgXjxUeBbEN7jw7/Wvvj
         ey3Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796384605; x=1796989405; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        b=bu2Kq0tPXdyO6Ez8sVWb8WDb/NU6u64hyYezw8ZGe0LzcIptYEo+wuiZxsMNUQfCvb
         0k4OnnHRiffkppyIi/IfUqUjbJUP1vhRgnhJrjwNe3jbvXrxYa1dJWS4mZ1aiQb3pyqZ
         kJ+zk9J6oVNIc9Np2M/Htn6G1ywgfWlrT+WuXa9iZVi3+cVluIx9NAv1lZUFgNP7DZiT
         UrwUrq6zP5Ac/EU4Qt3OkXcIqufpphsVvdEkz3IydJjVBcwpyw7NoYVvqw/02E2Pwh14
         /1vjuwHmN3lu1E7O8qdD2i9jTl+O/W7xTWjSyFXDB76fJY4slRJPwrCCL19RKiZAlhr9
         rYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384605; x=1796989405;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QWtCkcfeR3gFV+s5MatZEQqrscH1+YsOQamzjb9yn+E=;
        b=P4zOnJLNnfWnNTCfH+SROH5wWo1WFt/Fo6UIjHS1s/nEnThk+1zNT1RsL2oZ4ISlSD
         6djP7VE1WZxvJ1TBr8L8nmdNoKfQtDrJWrkHCme13Rtqs55meL+pJ7tAwclKdI9ESKqp
         R2QIBakcwv0vmxyivrxggpbhoaQY12ab8KuTMy5uOo+yY0L5/ic/pV5e7/QiY30CRYLt
         YIYFFWSocTBxVtC7fovyZfwJeGNWgmV9nI6GEW7dujRDHFGNbC/XFpEXVFDHur+9L3d9
         EnhV+ZjgqxJ4tJuzDILAYgkLsAQY2o/sKH5Pb2RrHWwoxMP9VQ4D+7+JKBvwfj81o0BN
         8Xew==
X-Forwarded-Encrypted: i=1; AL+hErEl//YvrihaGcGnMk74JlwFAiioQOCaPeAf4207AnO5gtP5W0enfX6wLRmRc+tV10VggZ+1++O24w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8bZfwIYciQqYcXzSPIV9Uo63aTJWcmSI3BJGVUHDjxpxRaiqrh
	ko82VunOdmH7P/Q8KrYlnZFOx+eTQWf75NBp1g53OZJljI2u9MiH5a/W8gWFKf/pwcbcU8GzlLW
	ZSJrAtrQHhwz33J3fgpDlr1V8ICTr7e81WaBdosdi
X-Gm-Gg: AZFdTZeFSbEoca55Cv3ifXrmaLhmqbz/n5TxtkywOJwGRYQhrPl0BedwhhTejv0bL4g
	YzBS5kGjKu760CqEGLeiNe1BEl1Ae5cMMrxCznUUF1bb3nSMBEkAUA7S0phhxSemK+dmoq0Lfk7
	NznQKrgyc3C/IcC1JZWAm0Jo8vZexppv80UaB1ongEpEI2mV5R9rFXIATid/bLVrOaDAlIJdbnU
	f4+1aS9ueKX5zRlwlzuxe35sjavQue76c1z5W30a5sx7bdQUiTjC7BWxUD3W5DuDvse2BicJ1BW
	6u33b2d5iqcg2FH+Jn7w7+2ZQdRiOAR++NYwubRsu59SpzvzJNOrC+oBiA+3hD4TejcTS7DFRKK
	mb/PWBkgj3UObnqJxR45n22X6wiWEqyETl2oGV3uY4/22rZggMoRzws+Eqi3WEcuCdLaSLsKY26
	jtbdl09kTso2Fhwt2ujk7CcDgG8VKScFRVtMMhQ5qpmK6a
X-Received: by 2002:a05:600c:c08b:b0:4bb:7033:de79 with SMTP id
 5b1f17b1804b1-4bbeb8d11b9mr21268165e9.35.1796384604636; Fri, 04 Dec 2026
 03:43:24 -0800 (PST)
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
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-3-8ca393e83e20@jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Fri, 4 Dec 2026 12:43:12 +0100
X-Gm-Features: Aa3M54oqfQdsw2ZS4sEcrCRr0IeVP3OgDpC9EKWU7CJ3Jz75yYjZS69MzhaMB9M
Message-ID: <CAH5fLgisvG2_yS5yf5msA3x3+cg7PBmNuthQ5AL7Ke7XAE58+A@mail.gmail.com>
Subject: Re: [PATCH v3 3/5] rust: drm: gem: shmem: Implement
 prime_import_sg_table callback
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
	Thomas Zimmermann <tzimmermann@suse.de>, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	nova-gpu@lists.linux.dev, stable+noautosel@kernel.org, 
	Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:14=E2=80=AFAM Janne Grunau <j@jannau.net> wrote:
>
> The C drm_gem_shmem_prime_import_sg_table() helper function uses
> `__drm_gem_shmem_create()` to create shmem objects. In the absence of a
> `gem_create_object` callback this allocates just a `struct
> drm_gem_shmem_object` resulting in buffer overflows when using it as
> Rust `Object<t>`.
> Implementing the `gem_create_object` callback for RUST DRM drivers is
> not sufficient as `__drm_gem_shmem_create()` uses `kfree(obj)` in error
> paths. This is unsound if the DriverObject contains fields with
> non-trivial `Drop` implementations as noted in [1].
>
> Imported BOs have no userspace creation arguments, so extend
> `DriverObject` with a `create_imported(dev, size)` constructor and
> implement it for Tyr's `BoData`, Nova, and the in-tree KUnit driver.
>
> Tested with the asahi downstream driver.
>
> Link: https://lore.kernel.org/rust-for-linux/20261118114102.490384-1-alic=
eryhl@google.com/ [1]
> Fixes: 80df573af9ef ("rust: drm: gem: shmem: Add DRM shmem helper abstrac=
tion")
> Cc: stable+noautosel@kernel.org # no in tree users
> Suggested-by: Alice Ryhl <aliceryhl@google.com>
> Co-developed-by: Sami Tolvanen <samitolvanen@google.com>
> Signed-off-by: Sami Tolvanen <samitolvanen@google.com>
> Tested-by: Deborah Brouwer <deborah.brouwer@collabora.com>
> Signed-off-by: Janne Grunau <j@jannau.net>

Reviewed-by: Alice Ryhl <aliceryhl@google.com>
