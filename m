Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798815480;
	b=V80x3PTZsdPbAJuHjBaeJGuCZ4VwBeuvGrRh51lVe3/pO28AjH42Q4x92scce4aDB3i0
	 +zB6Eyh1pRgMx3C2PQ6dimo5KgII6b2XLF+zR6AA1GvOlGUNhjdFIinvvKCq0HWg5eTSi
	 g8+F1t22xfduma7yp6OeBxwX8GChgf3vXu4cDMcfsnJYomfo8kNZY3tuykq+8eRvKw0ei
	 mfQCLdEXxQ1t+cIxsQjyYdQ+cpQM7kXV/esy15o+4pW7DabUFHzN4Bese1RPiwCATASfs
	 J1c3FpHyvRmzFfq03wHNc+Vr40AC4T60FKciwkOBtggCUc9hnTMrsnMQKEVJBbHx83g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798815480;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=mpja6uWg3W64kym039k+i7CFYeMe5k0MibY6n9bI4+k=;
	b=KnNGfYCBgjZfdIv8h+08dP8hBsWP2qBOHl7PPk5IBXP0fYhBlAB+lmd+Ynhw8i+XEzZt
	 re4pdQs1JBU1JbGx9Bsd3Bz9yBKPBsBmdNZ4WjUjZYOB2pqzOAhneujAoh8B2ckbUlmE6
	 bp++bvWZ4clojZATEvahvNOcUw/b6M+PvbGHPM3djOTCxD9EzEfFIg34Mkr+B9GTMvwVj
	 P9gspLVcPOfoOZE6aA9suYe7q6qU+pKNFDTLWOXOGW5PdRhNSNi5BavoQVh7of5j6e/G0
	 A78qcOS5kjjOYnOfAHVBEUjjYQMlOwaxu8Fd7zm+7fgTg28nst1zBgNtVFQi0RDqaqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OEGq5pI/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE36606A31F;
	Fri,  1 Jan 2027 14:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OEGq5pI/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 394F11F000C4;
	Fri,  1 Jan 2027 14:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798815479;
	bh=mpja6uWg3W64kym039k+i7CFYeMe5k0MibY6n9bI4+k=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=OEGq5pI/9cUifgkpNr6nMi9eU5HFyZC7MBv/LqvQd0fae4sfihNm+CoZdQToUYnB6
	 Q+swi84X5eOfquzHfEMbI6Q+cdHChfN1W2zzfDe4SrxXMifLCKBg3DPzqtlQhA8tGt
	 35gUSM9zDR2O2N8vsEd+KRNxaEv9dHdEmLYf1s02Q0bZXKZthApCu43isMZnogO9mA
	 fRzdnIT0/pBXzvxTLsuQFYpFqpTmfjcUsXslJggTH8f77B1bfHqJD4SwYcoHbecIob
	 TBCFTE7muWxv4bEYKbRabYqbWpHXfVAzwM/dxJO73RjezoFMVumv16FuOsqtLRqQBm
	 iScbJuLNShCKg==
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 01 Jan 2027 15:57:54 +0100
Message-Id: <DNZUV90O9XJW.12RFGWMJ38BTF@kernel.org>
Subject: Re: [PATCH v2] gpu: nova-core: wait for FSP to become idle before
 sending a command
Cc: <acourbot@nvidia.com>, <airlied@gmail.com>, <simona@ffwll.ch>,
 <ojeda@kernel.org>, <alex.gaynor@gmail.com>, <boqun.feng@gmail.com>,
 <gary@garyguo.net>, <bjorn3_gh@protonmail.com>, <lossin@kernel.org>,
 <a.hindborg@kernel.org>, <aliceryhl@google.com>, <tmgross@umich.edu>,
 <jhubbard@nvidia.com>, <ecourtney@nvidia.com>, <apopple@nvidia.com>,
 <nova-gpu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
 <zhiwang@kernel.org>
To: "Zhi Wang" <zhiw@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261230093717.210513-1-zhiw@nvidia.com>
 <f1f120c7-263a-4c2a-badf-3237a5e33ffb@kernel.org>
 <20270101123807.5989be20@inno-x280>
In-Reply-To: <20270101123807.5989be20@inno-x280>

On Fri Jan 1, 2027 at 12:42 PM CET, Zhi Wang wrote:
> On Wed, 30 Dec 2026 16:26:13 +0100
> Danilo Krummrich <dakr@kernel.org> wrote:
>
>> On 12/30/26 10:37 AM, Zhi Wang wrote:
>> >      /// Writes `packet` to FSP EMEM and updates the queue pointers
>> > to notify FSP.
>> > +    /// Waits for both queues to become empty before writing
>> > `packet`. Returns `ETIMEDOUT` if
>> > +    /// either queue remains busy.
>> >      ///
>> >      /// Returns `EINVAL` if `packet` is empty or its length is not
>> > 4-byte aligned. pub(crate) fn send_msg(&mut self, packet: &[u8]) ->
>> > Result { if packet.is_empty() {
>> >              return Err(EINVAL);
>> >          }
>> > +        read_poll_timeout(
>> > +            || Ok(self.is_idle()),
>> > +            |&idle| idle,
>> > +            Delta::from_micros(100),
>>=20
>> In recv_msg() we use the same timeout, but a 10ms interval to recheck
>> (which seems reasonable).
>>=20
>> Given that we expect a much lower latency here, is the timeout still
>> a good fit?
>>=20
>> > +            Delta::from_millis(FSP_MSG_TIMEOUT_MS),
>>=20
>
> OpenRM uses GPU_TIMEOUT_DEFAULT for both waiting for the FSP queues
> to become empty [1] and waiting for a response [2].
>
> I followed the same approach here and reused the existing 2-second
> FSP message timeout introduced by John=E2=80=98s FSP patches.
>
> Should we try to keep the timeout behavior aligned with OpenRM as
> much as possible? If so, I think it would make sense to introduce
> a common set of timeout constants in nova-core, similar to what
> OpenRM does, while tuning the polling intervals on a case-by-case
> basis.
>
> I'd appreciate some architectural feedback on this.

I'm not very concerned about keeping things aligned with other drivers,
regardless of whether that's nouveau or OpenRM. The answer should generally=
 be
what makes the most sense.

I this case I stumbled over the relation of timeout and polling interval.

An operation reaching the timeout is an error condition, i.e. we assert "th=
is
must never happen". Whereas the polling rate represents a realistic expecti=
on
for an interval a condition could be met. The actual chosen ratio of the tw=
o
tells me, how important we consider the latency.

Now, in the code introduced here we have ~20.000 iterations before reaching=
 the
timeout (whereas for for recv_msg() it is ~200 iterations before timeout).

As a reader this tells me:

  1. This operation can realistically take up to ~2s (minus some buffer),
  2. we expect changes of the conditions with a resolution of 100us,
  3. we really care about latency, i.e. observing the change in condition 1=
00us
     earlier is valuable.

So, my question is do those three points really all hold? If not, we should
change the numbers.
