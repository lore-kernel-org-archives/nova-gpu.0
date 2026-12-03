Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308377;
	b=M2P45x9gtak0dFaCm+umtXsbUfxAwbw1BrmaqfxnPaUvsQvE8vS8CGdnTe8xcJ/roiI7
	 uK6olukPFvgeKAtd3Ao8nDhbS5dWco5qtaXySSC7K715m3+SoRs+WYDSEJaigIonrEfpk
	 nWLauh+aZUPC/97zWxALgFIlJNtZzSa9lZYnia+pwUSZKMC6KQbZMz52vVOzF4G8tu+mR
	 oYx8wPJ6kUxoKghifIBvLQNkz9IcSdHhcU03iPTJB0lH/p7iO2Dnjfb9jZbtSgazNQs9g
	 eSvQiaaUDdLle2Iv3NBo7LKgjz3Nqa2I092W6fgJrXUANe7SF9ZJNvbPOIyYFxC6aTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
	b=0vez6b3ahJVeKkdWdEBC3sF6GeozZ7KqcSqfNCfuzOcSiWa9rz/tN/6DgnNYNwhVaPYB
	 3oLT67KFEjXi5WDZuG+p8U+WH0N4NhG38QAeQQRIPhsqIczrph+rGAKuOCKnoywOoBxku
	 coLNuFar5cfHwrvQXn7nkCVX5JCXh+eVMalnos+Anw+mWiF6WN3aNLvOV1f0Cd9qf7Irx
	 u3BW1M4VYV6WnJmc0eEHCTzzPKkraBRncGa8npHg/huv3GOcB/L7JH8nYRv+JFaTnHyEy
	 +4KsEx225IdEce0kMfieTa4JVifgz4PVeGC5nW0c0rIMMPKzfTAVuyE2+kYvDvQJTng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BEo/Kw3v";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B632606A322
	for <nova-gpu@lists.linux.dev>; Thu,  3 Dec 2026 14:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B632606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BEo/Kw3v
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0ace36e8eso1250149e87.0
        for <nova-gpu@lists.linux.dev>; Thu, 03 Dec 2026 06:32:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308375; cv=none;
        d=google.com; s=arc-20260327;
        b=NnTzqF+WaZ0oEggmk6t6/MIm7P7r0AQuQYmKoyRYhb8jiqWK2+plRycnWzewwVfxlF
         aJsVRjVvN4kDfFakSgdi1/yHuZybRcigkndt6y0yeBmz6VJggjHonQBNkqrHfn3DXp1G
         7C35PoqCCwNBLpR9O2vMqukpfJY1LwrYiDHA5/r0dhN+16Uf6uSXJdzhrBvzgBVhV0pq
         wQsF2PggkmPDGAduS3dxQgLVhSfPhKHiLxWHbvxKfJe5kMHALjUheJWayxxqaR+3fFgw
         rq6V4ACW+/y4xRcMNTltFnwTSiYLvI3rmNb8/lMLb9FsNNSnOl7J/en25oiEZS1VSZYi
         +GXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        fh=FBvzWrA4gj6t69C/k7nzH769HAliqDHYfDyujYK4IPI=;
        b=BwG+4RY15lCnytiV9aKjsOXm5th3QuRVH48FX/GfxsZclsOcKtlG7ET9cc1t8TQUGi
         sUsmaScVvbXr1+sr2n2hwjt7jUvL8rS48iDDIO7PA8R7QhC6+kg43crz7aslDD7ecGiK
         xw/JCbqVHEvzQk1s5nML9vwQc0GHeX56UcR1ciPue1bIxNM0GZevLXPf9j9weEB/ZRcD
         5Nq1rgu3VF7YIn26Uadcrtz91F7K0LFzgyr6MuapxEBoA/UV2FkYYTLUhaQWTwFn3dOE
         DK4nwcWO/1Szu3a0guZhmTkeFE6wY/WtDOAHoeAxnXkDLnMGokPeMD9XWE1b2ejy7m3a
         gPdw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308375; x=1796913175; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=BEo/Kw3vG1oG+ft1UjtVn/POvg4calBCC9PhaHNGCcgaeROX3ihH7mTrjlvwaVx4Fo
         V72c8YaILLDQu+HfzChfYeTXdTXH3l56P5fBjJX/t3lfknqrluCrz1P1Wd4nQX/uFU9p
         2oF/CVdVpjQJhgkOA2aO5euK4RpsYOR253zei3Z2K6/HU8BniYMQidVkFnoMkVzZb24+
         FqXsGl8svea/eIfJ4cox0c06d6hvXEyGqb3OOnbv3+Y8se/Vc/NbxW9CZw66eMMZkvaG
         kSPk8s24hPCVsZtW3hAdpTyUPD592c8pX0Bh9VjwR8rs94WOD1BbHdWfWRXIrKzMV5Aa
         oJGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308375; x=1796913175;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmRhc6s/+9z54kvuRGx1+gGCFoXNFpaHa4tuqGJ1Zlk=;
        b=yvaVkBMIz/BhomRzCE6UQUhxDyY14lO8zuRmxL194bsDIHJU1MEQCwQXl6prZYVSKr
         DgX4VjdzXbBs/GcQsvfQyfjYU+/Fx59eEe6dLb0qOH6GfIwpXUKugY1lcj4iCzyVde+A
         Csiz0ij5FWA1cm7L2Lud39KKOQI5IA/Tnh5uqXGMAEbEgRs3M/4Tl/DhFuzfczOJNNhf
         JZdzIpXkXCiMJM2gAWWcUt4XR0BKqXpV1rsLgMd2HgH8dmPpl+ub4QXbhU/wiLsFQZ/u
         VB8/7BBCLgZdSXdVsteMIf/CrBuy8KPwYUsKyXzlJJA+IKMCwpDJJnk6briTnEAOwtMd
         ATig==
X-Forwarded-Encrypted: i=1; AL+hErGYeFrWLhz3yQ1a5GVtecMFtcaD+cCNnAnP0yLbJX6kVm29xUBM3hPJDFarBKfR4pNNRQ5+E9935Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z8WzoZpm/mV9RPZMnNrIFZ64881jhLibqPXgowwdPzkL6aQk/nl
	Njj4HdzrMzSz/R4JpLAYuGyI4YipJ92r/tzHg+v1XKtYhWncQNnzwl6iux+eTwPb7oFIubL/k+j
	ROuJkMuS1ZCctY4ymyYWqiYkjPd9+cg4=
X-Gm-Gg: AZFdTZeWFqW44of2glw+HVkC2bSzCWjY9+EdwKRs7jk5Jr2kPCmJefyCLtszlYGX3dp
	c66q/ZScGbIVx/dTrg6A/2kSpN/yoCOpgmnkWGrKwUmELNxfHnKMiwOxRoG/nEGSC1r3OUnqutf
	RqHPubYHG9OHVLEYrQNeNbWR26wZsjgai6AHKa4ywY6y5hDVgQAgVnv77HHLpE7OfixIYuIiy9v
	lP4/NwwPgmoUn3vj5w3pkqVuENqYOxVFWrHuG/8+6vIvAcru1DNIrPVLieNAb0pQUBEWtuCwEw7
	ldZVUrogNKlV9tNxxM9LwjYnd4KrI2EgudLzRY0yxbUeH4BmQ/QeJuONjKUcrS3f5GSiI4DJDcn
	YdBoACU3WVWXT6OC0FmuMQxq0KfnDqDdWEpvXXjSumIZOjKQ7EtWBbDp6kR3FztVeWVMDxvO5Ux
	4g0L9n/Qn3MQA8PRgPXap3cPcB5McLV0BWHDB90APcghWgWiRkGAotzE/DZRa12rgixRyV6Dm0Q
	Ug6MDCanSl9YWk+1SYwsz7z/iWDp+xw19BIsmhl2qK8uS48AX2EVt7LqaiK4KaRt9Tum3TT
X-Received: by 2002:a05:6512:3e0e:b0:5c1:5703:46ed with SMTP id
 2adb3069b0e04-5c37b2cdca0mr680891e87.6.1796308373971; Thu, 03 Dec 2026
 06:32:53 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261203-b4-r000-switch-v1-0-b1463ec6dae2@nvidia.com>
 <20261203-b4-r000-switch-v1-3-b1463ec6dae2@nvidia.com> <axF2hLqWs-uJhuDb@houat>
In-Reply-To: <axF2hLqWs-uJhuDb@houat>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 15:32:42 +0100
X-Gm-Features: Aa3M54pL8v8CjYEAmB5Y5xDEnUD4pbJZ35eYZfHQpIC6gdrtTb_jxcsN4thwm-M
Message-ID: <CANiq72kOPv-e7JBEg1=LSBzNu6vseofsbeRnLtsojCE5uws92g@mail.gmail.com>
Subject: Re: [PATCH 03/15] gpu: nova-core: gsp: populate VF information in GSP_INIT
To: Maxime Ripard <mripard@kernel.org>
Cc: Alexandre Courbot <acourbot@nvidia.com>, Danilo Krummrich <dakr@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, John Hubbard <jhubbard@nvidia.com>, 
	Alistair Popple <apopple@nvidia.com>, Timur Tabi <ttabi@nvidia.com>, 
	Eliot Courtney <ecourtney@nvidia.com>, Zhi Wang <zhiw@nvidia.com>, Alok Kumar <alkumar@nvidia.com>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 3:03=E2=80=AFPM Maxime Ripard <mripard@kernel.org> w=
rote:
>
> It looks like you have a spurious comment here?

It is a workaround to get `rustfmt` to do what we want, which avoids
merge conflicts; please see:

  https://docs.kernel.org/rust/coding-guidelines.html#imports

(We are trying to get that feature stabilized in `rustfmt`; we may get
it for the next Debian Stable; otherwise, the next one)

I hope that helps!

Cheers,
Miguel
