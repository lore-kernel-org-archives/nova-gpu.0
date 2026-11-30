Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041954;
	b=cw6YZ2hhO3CMxPN/z0kgcGHxtmQZbpr9IWZbus1gFj5FlG6gpPMmPahbcL4Ib9lBXSFe
	 JFaQWTN/1pXm5XdquXFD31n05Lm6opb4dxEqv5MLe/j3s2lVHMKr1YTt2V7ioy4GEDZIU
	 Lh3HeY9MpoL0d/ROPuFrFxOCYgwxblDpLK8S1j2UOEaTNs6+zfe7aNoCnYKZYv2xG7Ska
	 irnL2dTrrsVEK8V+Hu53jDGfasMdJd0s68LSiWYChkqd1B9l6g6QQW2mkl8d5uRRXICFE
	 usALcOKcqXtQFgDEL3iPMt+CSi7Weusb2ZQpN57tPMGsp/FtxQCYHQNXgH2RUUR0x5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
	b=ezQVZjzMoM6YIsQT6dhKbFK5VscpYum7aEP0hlyOFqx/5HjE9oC3QWpWEXCz0oMyPIBk
	 I4EGLSX5IaW3tv16Mt5smXb1A3pIkZktTfZ5WE5lqVf3YdonGixRbx3018WwBvgeGlxY9
	 GkgT2xc811Zbr2JxLw6wFfOlG8Pi9w7MFBGVuyBx5rl/Bx4cYxh4Fu3y1I4v9djV3AcNZ
	 noeQppuTzwDm0u39SdhUx+qPwCmIihrEZxDa0MvYpVSllsN83k2SjP/uj6iND1J+Cki4k
	 XcPokhvebr5yQMqe5DRQcIiKOz+fEOAy1M0Dowe5R4Hle4nji+mWQPWgFzGURV5kdTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXuX5rZb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8EE9606A689
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 12:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8EE9606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nXuX5rZb
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6106511f8f.2
        for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 04:32:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041952; cv=none;
        d=google.com; s=arc-20260327;
        b=gUGCLyiK9iWTyF1W82oO7nkuHaFE7gLX9Em1FpcmRY7bj8jPYM3KQpL6cocEQeZPBv
         IGmKjSC0uBGNtkTzOL8WwzoP3vGP+3vDK9VXn1I5XS/sv+VJplWu3nnS/icmKcb9U4kd
         +5hZSKOYlKQl8qjv4ZAVms2d9KeeEFr7pzpyHOYZYm80ENrb1KhBMmiGOciFB0NSXlkZ
         DA6bRuOoG792jcZPxAzvNwCp3/kdBt5m90Hr2HtHCDbbG6ztbHh4AQOK8Am9ZuarB8Ku
         xUxrazA+w+rGAokB42GsHdiGUqlWhChVNrQ+tB6Nn5P6BR8aX2lO9u2ZYlDjTgb8O0oQ
         EF5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        fh=qRBOPno2RyEOw+QGwEdtMYVYAQnHMSfdFIBpHWe0oOg=;
        b=bLIgtTCUWutyDpiRmPq+BlI/8Cu+qShyIBVpEjnpPlWlNaRyFFRfh9ap3A5tK68+Ix
         KUcbHgy4H+luh0SqH4NeftFC0GvCDGllPtomsiSns+O+3i9Ssjf0jErr2xsKWrg8FPDN
         fGimO+VPTFw0AYZd09dbuWBfbPpxbJ5nqWFxvbI0d6V+vXCW2afWnko1sviKH/8K/S/O
         +6EgmeE7inULU2+laGqK2ebSGwaNFEj7djlPpuXW3cm9K+/avS05sCsmEZ7MnuhqHFx5
         JSNDS+/+Ki7w+8325toCgHfJvYT4p8HVOGiUmak9jmwWUIXkO5qVcuqdaykVHYyoN8L4
         WVhA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796041952; x=1796646752; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        b=nXuX5rZb+edefCeSfruOv3ji9jK8CEs5zYpa10tBAkGp35ClGtLlU43siLU2L0l+Gy
         IUY4QvGzUvT1WVjp0LmHEwMQRawXBv9Wwrce2X9G8bukgXU3UKejXWZvxxRP4uiWy7da
         DzKdXQzI5QFD5vq45i9O4UHkBAMYaADrST0pRhUTT9yWZjLrPnxOUY6MDxN/LGyLMpUp
         j+zPFdW0Ns3+NJwHF3nz2nY3TCDqmy2noNQGzlWcLz+C+dx9Eg5fUXl3jJ7b/eyBliPy
         q/kVmq2+/imsPlI0ya0lJktbNvOkkEphy56710pV3vQkHdjk7Ile6RTRPAJbuolfU5IR
         3ULA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041952; x=1796646752;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Evp85lcbZK6S9mO1f2V3T517roJU7gLpMJ4tPOcVmJY=;
        b=KGZc9ivb/9Cdfvr8aGxjfAj3uJBrP9qQQmdh2hX225uqVQoNKwfRz64x6q43N4NtGr
         C3wBG1YkgfY3YUiQfXf5lcZHw/8ANm06N1Kz7Pk0E9nt5q7qV86HTHhEBBZo3jOPYu/9
         GsMVAQYr9bTfwqW8RO5AO4uLe1YYfY6a4S+RE0bQYkmEkuY2qC2Tg+R/xGmRRBeez3Q3
         zHHC6by16Mz9fN6VmStC4Hijm6fuWd86Kh41cly0ua1SafmCdSs3n1iVlNH5657VWZt9
         tQTzasuyHz+QGqHR4wSFFOgm3HNhY9AarHmRd4g8N5q5vbmhynNOTV6J/Rglb83zRnG1
         rihA==
X-Forwarded-Encrypted: i=1; AL+hErEt6xtNtG7TFpRgUYacTjZ6ugMu1n9qhSX18byEfcQZZc0Ibvh3XYm4ZkL0F1Aym8SpeQoDZ7Ys3w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+aitkCo2sowruEaQ5vpZUHNev6AsjFISOJ6y5yqBhkO48PyzBT
	FpB2Te2u3lED3f02LxxEfGufTIBmQ1HtIHuuruDGNkMIVKa2Wd80vmAEoi8xFs5LFNxDhAcWiqm
	TZTAFUR5vVjIZH6VBDuGSmBfxPMLzYrsCWVmjDF6A
X-Gm-Gg: AZFdTZdx25SyqqVvuPuVLJxV5AkwkRo86I6l3DA8kJkoJG1srwEZnuMCX4BV3RS1Tl5
	dLYo9aFQo+XnlXj7yXdrT5Yg6HANtcryCH2BSddlj/M1N73cPlDBj3/Jrybea2yttdvPNhgnyyq
	PwieQh8r656Gr6/8F7qZYkPGHcSxnhaYk3xb6x+l6BztiG3/Ku6MHZB4gNx84knYI5GLMdBnhSk
	CXXK95MZXMiSokTj0WmkcRUSjI+L8aw126k33l0Z/sRNra+5fktJSdTvBvDU0kRYsl6iSUt7HZQ
	0ay6MY8jJkyGM/OE/kEUKKlW164JOtHLG/tMTEo0OlYkzwJN8IDfTkQXaOfRcBMNQG0jBoVbT+A
	R561NSCCX6P+ReR3FNP6t7Asd10aJS/81nQqlYTeeWQWhim7BcVB8TwgFukTDwpQP8pwK41GTG7
	w3jfuzX7hOPMI0KZCZRacx5iYF6ppUK5JJDfYow7vcHjRE
X-Received: by 2002:a05:6000:4382:b0:4ac:a772:6485 with SMTP id
 ffacd0b85a97d-4aca77265d4mr65228103f8f.31.1796041951490; Mon, 30 Nov 2026
 04:32:31 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com> <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
In-Reply-To: <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:32:18 +0100
X-Gm-Features: Aa3M54pQcB538YHINrvrQm-26deiqY09De5XfAGHy-0_8gmWuxcX67qZ-JoosVk
Message-ID: <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:48=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> On Mon, Nov 30, 2026 at 11:18=E2=80=AFAM Alice Ryhl <aliceryhl@google.com=
> wrote:
> >
> > While teaching the Rust for Linux course,
>
> Without context, people will not know what course it means. Maybe add
> the company name?

Yeah I worded this "my" elsewhere but forgot to do so here.

> > integer, so it's not clear what values about i32::MAX would mean.
>
> "above"
>
> > This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> Yeah, I am not thrilled about having two ways that look different but
> do the same.

Well, I don't think the current behavior that has errornous behavior
is great either. Perhaps we can just return Result<()>, but I am not
sure if any DRM drivers actually need non-zero return value.

Alice
