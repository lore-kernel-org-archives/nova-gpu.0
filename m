Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796743234;
	b=McVdfdTmSlbHD/ecjppNP04gFKW6k/iK+kbsKCWcNkJv4WeBynWF/Nz2/QjbAsAiRsmU
	 hoaKB69aiN/UHaLhMtTqzcVDqeGbnF5lLCuG+btilsKw6IEM8OJ4HGcnf4OjgH3O5GzFh
	 +9ZJx//Mwo4zakyn+vyW8uxBu6av2E1IR9+jIfR+VT64o9rENN3nNooMi2s6ev01M3x5l
	 iBm/vW5pQgveggTlN1ctwPGjr/9c3UMBdyczwDaZqT2hR0WsBkLmzxFXwh338otd+x8Uh
	 j0ekxO/awlqB22D00AE/PMotqNSmYVv4JPFYkN0/kE92EL/6JYPy/2S235QLR0fw5pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
	b=nzwOpSWXPL3UnSHTAxRH4lRssicHU2F/QMRgO+9W2ZHr4ntXt/xrzG1vXqz4hN7/vpzN
	 t+/k+h75/BggIcEKCcaQjeHLRo7NT3rc4euR0tXHiva38rOg4ptv1XxT3oZ05K810dxIS
	 IxkjPlE2JuebHjSmPYOe/vwtF7itX22eObMC68TxNKiEgx3gzYNuv/6TE/jXJzf/Bv+Wv
	 tKEjQr5MOghapUO+r5ntPxwbX23n5l0PzURlx2D1rEdHmNasclvyRLhwx/ZZOVQGtiw77
	 INzNWO1Il71u3Yr7iPUovMluYNs8rjZ3hOH2Mwcjf8T6ZgIE/Ldvm3SsyPgHfeFsE+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dqvF/VDa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF890606A32F
	for <nova-gpu@lists.linux.dev>; Tue,  8 Dec 2026 15:20:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF890606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqvF/VDa
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c1ad0d0b72so315422e87.0
        for <nova-gpu@lists.linux.dev>; Tue, 08 Dec 2026 07:20:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796743232; cv=none;
        d=google.com; s=arc-20260327;
        b=LcV7WzHOSEB6eSbqJcXg9fHZS82sEU3FipIu2TBJaMdUb/HMw7M+ERcYOfR5UoISKJ
         1IVt5WDOIOlAQm3A4+1YTPvLKaulBHRpcPKQy5H8DhljmEUFB3CxlPwMTuE6ZcP17bK+
         yalGpDLFRg0Jh8q0MHuQogjeLMSaO3kIl7uE+vPOhze39nfOWn8JWHvOPt4bwa1N9CcH
         LecM779hN8yMXb4LeRaKpD1gQcObecE9BYUdfvJwelur0nBTGC8agoLzZ6OXIgwQHCeK
         arOjiZUrfOmnbjj1xMdPVisdq3ZwZFecCGKn6ka9HLLEoKlQM6P3CCz20SR2LOGnFb+V
         /wEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
        fh=6RUEqg0hD3mqtVeob8OAuZxCjk1JpYkylOEIAAyszaA=;
        b=k31sf1NpQ4AsKKfkBlvELPmV/QQUBjQbNsPMMvNys6prCyomIgjtc4Iac4FL61//Wz
         RaSbMJNFWkTkJHo/TMuUqOsM/u0nTAOV9qvrDo4PyaTLmJ9ILKcet11k8fnCs4cIdDA1
         JNrOfIWqjl/IjJnQykulCf3H3BPvhWRJTlNZ1R9YuIuFQ5q24HeDYS9FX9PRF2+TCgz/
         sBjRze7Zc7qRyeDJ1qUdf/MIFYOHJybIRmUppy4G34o7QvnJe5Ozxa/SvHM5Xry2V+1y
         9wUFX9XtAkXVznCHlGMcFgtEg3Ta49BewOHdCSCQZHl7PlOT+QgSEUt8oh3jK/h4kWEb
         kTDw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796743232; x=1797348032; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
        b=dqvF/VDay+gM32hl8X/aUa3ubchLItIBQY70oHG0YC8XMf/GjcJOFA1WjfZeAXktiC
         0H5xEjay94HdJd2j0vYsSjZp/RMc/BiQRWLjWMVIHIPyQ4E+Haja3yH+k5SNtJCYxZ2N
         RSbeawwFL9nUJPdQDLUgm222vBR87ridqUJpFcLIeQoU5Al1FTe6R0iHT7Le/wqeY9fQ
         GMq+JbTHXTZQt5aQPO4SWS5b8Lxd6UcDIpjxFpNBbXSTMe/thwZaTXvzuNXtb4MEBoTM
         qjo7Q9dJgEUk7t9TCFuKLECuWsyPtKbHWu7slMyQsR854GPsfiMJp9qO9xbae5xoI1B2
         htVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796743232; x=1797348032;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UIsw8jLJswfrm3zaEABZLE7MPNm2iu579KQzCrZ/yTM=;
        b=Iu/zt4l35B28Sa1nSO3Ht0B2jmxAyS3pUUIE5bYpswfSYSTQdyf5NjROqrl9zdzn+f
         /snr70ZE0GjzS8HNQgDxPzEoESiq/Xi2GJnObpOKjFuVfW/PIyESpEHwJOWOX4lg/4T9
         YDU7WxIsZcpUrI6jVnwmIqfrtHIHw4Lf8nPXqK4zGQ+/BONPLQnoc6pkD3mHGd4hiqOJ
         9/8yrPxhNJm+k9bggQi9XAxqxpia3vcty9OL/0neWX/FXseMfWzXeHXOmENa1tcE3gdD
         Kc+VobAvxIRFjcFRAEIQx7UdmL5V7hcsNoeUSKCAeJ0mrofSp0TrqmtqL4bGtYHrG0y5
         1H1g==
X-Forwarded-Encrypted: i=1; AL+hErG2tiVJReg2L0fLl1bkI9MYJt9FQFsFoRIP7vhzzaiBwyslbVP5s0R7YT9+o0SkNASDk0dFzGeNhA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHgGa/dbaHeuaKi6+dV0WwL7VwhQmagLyGI5GiK8W9QxKUnYGW0
	PRZeyRDGiPDd25G4iorXzjq5UmrtIBRbyXCxSrMau/zNg/Qony+lFqXveXTXeV0icgo/PYXpTCe
	ibnfhHYhBSoiSpANXBecBqdWRsH+jggI=
X-Gm-Gg: AZFdTZdawxZbFYCAokCn6DTRdnnZXhj04QnfCJuW265Ko9E8JNOUP6y3DJHTHJp2/oT
	bpMR81wzIauDiWvTI9Wll/DIo/pTKTvTrY2fL3CSCbphOwYFZN8PKnCHvnexX0UzzBBWhapXDQY
	F4NOaCtDYxJdQen5E+7OuF8lsW2Wm4iuPxWe2p+93qbwvgjN1/wUj0zDy1N8MKfARnzjDnjiMbu
	tgmXxQpafMuYaWsUlJrvd9rFGM/GgQLJs3f0p8r2rF/Im9H/YNHKzHNDM+1BjR4o7RyWILu8AeI
	9GdxV9DpmRU5En4S+j615P5o+4SkTYzHN+etaKa40CP8Ki710HxtLBGEU749qXEv7yhE0KyX0BG
	M+jN28nvvkjL1s+yxap6UFKypiRkHb0A5zUzYm0D9rKXKlo2bPhc1DWOB/K7EMXztjSOE1wks9+
	mQjx+qXUIUpyhf4z5KTFLJC8x3BNjk0g4T+uHwuP/KErinxMXlIk4hba5qEuk3AKU21zQ0eXxym
	Cx20PwxHuioPXMkA2Cn6oAZ3z76SJeQhgbKpcrxMhDIL2ETB++CfyowxSGNp6QpQQu6Ddg=
X-Received: by 2002:a05:6512:2312:b0:5c3:a067:567e with SMTP id
 2adb3069b0e04-5c3a0675909mr2000439e87.5.1796743231849; Tue, 08 Dec 2026
 07:20:31 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261204034830.117532-1-michaelkongboming@gmail.com>
 <axQVXbwbR-U8aMIp@yury> <CAPmuOwBgk9Nkvxw=oHfr9zXwzS3NWSNvSM6_5G-Q9Ji6w6D2uQ@mail.gmail.com>
 <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
In-Reply-To: <DNFF0QTH8LDF.19U1486HZMO7R@nvidia.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 8 Dec 2026 16:20:20 +0100
X-Gm-Features: Aa3M54rhknnmj3nsrO_gsVir_hWBzzOXy7JJPmr5CySkt1GC-pprutsLHdGYy_M
Message-ID: <CANiq72nu9aMzB887LM+vvnVhmtXCUn8NYA2n=TMdTD8_kji=zg@mail.gmail.com>
Subject: Re: [PATCH v2] rust: bitfield: implement compile-time bitfield!
 overlap check
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Boming Kong <michaelkongboming@gmail.com>, Yury Norov <ynorov@nvidia.com>, 
	rust-for-linux@vger.kernel.org, ojeda@kernel.org, gary@garyguo.net, 
	Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Yury Norov <yury.norov@gmail.com>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jakub Kicinski <kuba@kernel.org>, 
	Alex Deucher <alexander.deucher@amd.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jens Axboe <axboe@kernel.dk>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:19=E2=80=AFPM Alexandre Courbot <acourbot@nvidia.c=
om> wrote:
>
> In practice, we currently have 2 structs with embeddings out of 234
> bitfields/registers in the code, and zero pure overlaps.

Agreed, if those are the numbers, then both should be tagged.

...unless we know they will not scale like that in the future. Perhaps
Yury is thinking of other use cases where embedding is very common?
Still, even then, we could introduce later on a way to allow embedding
by default within a particular type for those use cases, rather than
allow it globally for all bitfields.

Cheers,
Miguel
