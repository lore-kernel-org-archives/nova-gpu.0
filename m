Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497778;
	b=X5LYs7ukx/Fn5Hx6+jFoD9ATrRSRQB4vC+sGV7qegdbyiyF6n3+QgS93f43SdeyjHVAZ
	 JbIJ0ChC0K2QFrNLnRauo77e75O/egJ00FSGr24e2cqSPV+SMNRzpCus5/RRN0aSaOF8k
	 4FdeVIdifY+3PrIPB91knHgWCEA37snJ+BV6DmBqHY27iSCKxEUfneitLFqH/VDtJqK51
	 iFLuFZxptxmlG6UU9CFCdbVjy59NPloeTdeYERGeIbyw8TRQ2Rjbe+2u+FmUfjoTW+RID
	 +Du6aGMJ8xCgaKhaQf+xIJ6sCtg3BIJIJ+k9+qJQXyKzMz54CFKh1OOke7pNc1qEzoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zuyShtpt9Z12c9lguIdYoirYjGFhRl6ZcSrfRbFc+10=;
	b=rg+MLBS5ol2w3U5pEiYh7NFosW/3q9czkmei3dfi2V93u+8MbOXxj9uaQYZ3P6dbu/3R
	 oefH+t72lfKHH8TYW2KYPenmKdiql2mBzBw1O8MZy7iaI1cotmQ+wIb4ZghYq4D2FPDks
	 bTymDQ1fI4li0aRMO7qUa5hUM38TBhTgAzAuhq8CCYneUAriD+pG9fnol7xyfUvVn5EWc
	 sA5l8Ykh96imb5WrDsr7ccT+naHy+Zr+NVb3vfnFplT8LHNXE/ocfwF/zSTpkmcqaN12B
	 vLwkrrFwSRy5VuLzk8NS4PTEXbSn7e6MxVVfDAGifKAB0a0CHYq6sY+Rg2AwjrXNZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih5248Ln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAA1606A339
	for <nova-gpu@lists.linux.dev>; Thu, 17 Dec 2026 08:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ih5248Ln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0361F01567;
	Thu, 17 Dec 2026 08:56:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497778;
	bh=zuyShtpt9Z12c9lguIdYoirYjGFhRl6ZcSrfRbFc+10=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ih5248LnzkQCwT2IW8p/vNxj5dkQTT9X3uMlRCdBeBs4+6uie+yd6xIQJ6YuCEB0j
	 ic64JZGf1CllX0zuKnCLX1be5BaceeL4FByJWkngztfjXMmsh9KL0844vxGFHVv4hT
	 cpsxI8UCY4u5jbSG/uaVmLBQX+1thKlGyw5b3UfMSgWWrEmhF9QkDQCoZM9xKA+UnX
	 zP5H8DBLwVbaq3PjghVdhio2l0P/KdYAVPgzKnP/H1IksBzo8j+19UWnpSYJBFrStC
	 3sVMmkHD/zVuwYvdON0Y8ih2fYx2bpnEojTDclAQXgfqGkq9lwXxv9ddbNM4FUepRi
	 ezataCq9GU1Zw==
Message-ID: <sashiko-outbox-274834@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 15/18] gpu: nova-core: switch to the r000 GSP
 firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Miguel Ojeda" <ojeda@kernel.org>, "Boqun Feng" <boqun@kernel.org>, "Gary
 Guo" <gary@garyguo.net>, =?utf-8?b?QmrDtnJuIFJveSBCYXJvbg==?= <bjorn3_gh@protonmail.com>, "Benno
 Lossin" <lossin@kernel.org>, "Andreas Hindborg" <a.hindborg@kernel.org>, "Trevor
 Gross" <tmgross@umich.edu>, "Daniel Almeida" <daniel.almeida@collabora.com>, "Tamir
 Duberstein" <tamird@kernel.org>, =?utf-8?b?T251ciDDlnprYW4=?= <work@onurozkan.dev>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, "Alok Kumar" <alkumar@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261217-b4-r000-switch-v4-15-5bdb5cfe3d4a@nvidia.com>
References: <20261217-b4-r000-switch-v4-0-5bdb5cfe3d4a@nvidia.com>
 <20261217-b4-r000-switch-v4-15-5bdb5cfe3d4a@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:56:17 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] gpu: nova-core: non-monotonic BAR0 queue pointers break GSP
  reset recovery
- [Medium] gpu: nova-core: DMA TOCTOU on QueueElementHeader can panic or
  livelock cmdq
- [Medium] gpu: nova-core: 1us BAR0 MMIO busy-wait polling in cmdq spins
  CPU
- [Medium] gpu: nova-core: DmaGspMem::new() leaves GSP queue pointer
  registers unzeroed
--

commit 177b8e42067d393d28291f44ad5937e75825da7b
Author: John Hubbard <jhubbard@nvidia.com>

gpu: nova-core: switch to the r000 GSP firmware

This commit switches nova-core from the r570 GSP firmware to r000,
updating the bindings, BAR0-based message queue transport, boot sequence,
and shutdown path.

> diff --git a/drivers/gpu/nova-core/gsp/cmdq.rs b/drivers/gpu/nova-core/gs=
p/cmdq.rs
> index a2358f7224afc..8d2b29f0e2c0f 100644
> --- a/drivers/gpu/nova-core/gsp/cmdq.rs
> +++ b/drivers/gpu/nova-core/gsp/cmdq.rs

[ ... ]

> @@ -175,12 +181,22 @@ impl<'a> DmaGspMem<'a> {
>      fn new(dev: &'a device::Device<device::Bound>, bar: Bar0<'a>) -> Res=
ult<Self> {
>          let mut gsp_mem =3D CoherentBox::<'_, GspMem>::zeroed(dev, GFP_K=
ERNEL)?;
>          gsp_mem.cpuq.tx =3D MsgqTxHeader::new();
> -        gsp_mem.cpuq.rx =3D MsgqRxHeader::new();
> =20
>          let gsp_mem: Coherent<'_, _> =3D gsp_mem.into();
>          PteArray::init(io_project!(gsp_mem, .ptes), gsp_mem.dma_address(=
))?;
> =20
> -        Ok(Self { mem: gsp_mem, bar })
> +        // Zero the driver's queue pointer registers to match `cpu_write=
_ptr` and `cpu_read_ptr`.
> +        bar.write(Array::at(0), regs::NV_PGSP_QUEUE_HEAD::zeroed());
> +        bar.write(Array::at(0), regs::NV_PGSP_MSGQ_TAIL::zeroed());

[Severity: Medium]
Should DmaGspMem::new() also zero NV_PGSP_MSGQ_HEAD and
NV_PGSP_QUEUE_TAIL?

On FSP-booted Hopper and Blackwell GPUs, neither Gh100::boot() nor
FspUnloadBundle::run() resets the GSP falcon.  If an unbind and rebind
without a PCI reset leaves a stale value in 1..=3DMSGQ_NUM_PAGES in
NV_PGSP_MSGQ_HEAD before GSP-RM reinitializes it, Gsp::boot() polls the
register as soon as is_riscv_active() returns true, accepts the stale
count, reads the zeroed gspq ring, and aborts probe with EIO.

A stale NV_PGSP_QUEUE_TAIL could similarly report command consumption
before GSP-RM initializes cpuq.

[ ... ]

> @@ -291,12 +296,14 @@ fn gspq_readable_slots(&self) -> u32 {
>      /// - `ETIMEDOUT` if space does not become available within the time=
out.
>      /// - `EIO` if the command header is not properly aligned.
>      fn allocate_command(&mut self, size: usize, timeout: Delta) -> Resul=
t<GspCommand<'_>> {
> -        if size_of::<GspMsgElement>() + size > GSP_MSG_QUEUE_ELEMENT_SIZ=
E_MAX {
> +        let message_size =3D size_of::<QueueElementHeader>() + size;
> +
> +        if message_size > GSP_MSG_QUEUE_ELEMENT_SIZE_MAX {
>              return Err(EMSGSIZE);
>          }
>          read_poll_timeout(
>              || Ok(self.driver_write_area_size()),
> -            |available_bytes| *available_bytes >=3D size_of::<GspMsgElem=
ent>() + size,
> +            |available_bytes| *available_bytes >=3D message_size,
>              Delta::from_micros(1),
>              timeout,
>          )?;

[Severity: Medium]
Does polling BAR0 queue pointers with a 1-microsecond interval in
allocate_command() and wait_for_msg() busy-spin the CPU without yielding?

With gsp_write_ptr() and gsp_read_ptr() now reading non-posted BAR0 MMIO
registers (plus mb(Full) in gsp_read_ptr()), passing Delta::from_micros(1)
to read_poll_timeout() routes through fsleep() to udelay(1), which never
sleeps or reschedules.

During Gsp::boot(), send_gmc_command(GspInit) waits with a 15-second
COMPLETION_TIMEOUT while holding the CmdqInner mutex.  On non-preemptible
kernels this pins a CPU at 100% and hammers BAR0 PRI bandwidth for
seconds, starving other tasks and RCU grace periods.  Using a sleeping
interval above 10 microseconds or adaptive backoff would avoid both.

[ ... ]

> @@ -327,76 +341,73 @@ fn allocate_command(&mut self, size: usize, timeout=
: Delta) -> Result<GspCommand
> -    // Returns the index of the memory page the GSP will write the next =
message to.
> -    //
> -    // # Invariants
> -    //
> -    // - The returned value is within `0..MSGQ_NUM_PAGES`.
> +    /// Returns the GSP's count of posted messages.
>      fn gsp_write_ptr(&self) -> u32 {
> -        let ptr =3D MsgqTxHeader::write_ptr(io_project!(self.mem, .gspq.=
tx)) % MSGQ_NUM_PAGES;
> +        // ORDERING: `readl` ends in a read barrier, which orders this r=
ead before the data reads
> +        // that follow it.
> +        let ptr =3D u32::from(self.bar.read(regs::NV_PGSP_MSGQ_HEAD::at(=
0)).val());
> =20
> -        // ORDERING: LOAD->LOAD ordering needed to order `gsp_write_ptr`=
 read before data read.
> -        dma_mb(Read);
> +        // Ignore out-of-range reads (e.g. a register zeroed while GSP-R=
M is suspended).
> +        if ptr.wrapping_sub(self.cpu_read_ptr) > MSGQ_NUM_PAGES {
> +            return self.last_gsp_write_ptr.get();
> +        }
> =20
> +        self.last_gsp_write_ptr.set(ptr);
>          ptr
>      }
> =20
> -    // Returns the index of the memory page the GSP will read the next c=
ommand from.
> -    //
> -    // # Invariants
> -    //
> -    // - The returned value is within `0..MSGQ_NUM_PAGES`.
> +    /// Returns the GSP's count of consumed commands.
>      fn gsp_read_ptr(&self) -> u32 {
> -        let ptr =3D MsgqRxHeader::read_ptr(io_project!(self.mem, .gspq.r=
x)) % MSGQ_NUM_PAGES;
> +        let ptr =3D u32::from(self.bar.read(regs::NV_PGSP_QUEUE_TAIL::at=
(0)).address());
> +
> +        // ORDERING: the data writes that follow must not pass this read=
. `readl` orders only the
> +        // reads that follow it, so the writes need a full barrier.
> +        mb(Full);
> +
> +        // Ignore out-of-range reads (e.g. a register zeroed while GSP-R=
M is suspended). If `last`
> +        // made `cpuq` look full when the register reset to 0, GSP-RM ha=
s already drained `cpuq`
> +        // before suspending, so advance to `cpu_write_ptr` to avoid dea=
dlocking the next send.
> +        if self.cpu_write_ptr.wrapping_sub(ptr) > MSGQ_NUM_PAGES {
> +            let last =3D self.last_gsp_read_ptr.get();
> +            let ptr =3D if ptr =3D=3D 0 && self.cpu_write_ptr.wrapping_s=
ub(last) =3D=3D MSGQ_NUM_PAGES {
> +                self.cpu_write_ptr
> +            } else {
> +                last
> +            };
> +            self.last_gsp_read_ptr.set(ptr);
> =20
> -        // ORDERING: LOAD->STORE ordering needed to order `gsp_read_ptr`=
 read before data write.
> -        dma_mb(Full);
> +            return ptr;
> +        }
> =20
> +        self.last_gsp_read_ptr.set(ptr);
>          ptr
>      }

[Severity: Medium]
Can a GSP falcon reset or PCIe link loss regress last_gsp_read_ptr and
deadlock command submission?

gsp_read_ptr() only checks self.cpu_write_ptr.wrapping_sub(ptr) >
MSGQ_NUM_PAGES rather than requiring ptr to stay in the monotonic interval
[last_gsp_read_ptr, cpu_write_ptr].  If a falcon reset zeroes
NV_PGSP_QUEUE_TAIL when cpu_write_ptr is 64, wrapping_sub(0) is 64 and
last_gsp_read_ptr regresses to 0; cpuq_free_slots() then reports 0 free
slots and allocate_command() times out forever because nothing can ring
NV_PGSP_QUEUE_HEAD.

Three related gaps follow from the same checks:

- When cpu_write_ptr < 64, a PCIe surprise-removal read of 0xffffffff
  gives cpu_write_ptr.wrapping_sub(0xffffffff) <=3D 64 and corrupts
  last_gsp_read_ptr to 0xffffffff.
- When cpu_write_ptr > 64 and NV_PGSP_QUEUE_TAIL resets to 0, recovery
  only advances to cpu_write_ptr if used =3D=3D MSGQ_NUM_PAGES, so a stale
  last_gsp_read_ptr 49..=3D63 slots behind still starves multi-page
  commands up to GSP_MSG_QUEUE_ELEMENT_SIZE_MAX (16 pages).
- gsp_write_ptr() likewise lacks a monotonicity check against
  last_gsp_write_ptr, so a zeroed NV_PGSP_MSGQ_HEAD when cpu_read_ptr is
  0 or near u32::MAX can regress it and hide unread GSP messages.

[ ... ]

> @@ -642,23 +626,34 @@ fn wait_for_msg(&self, timeout: Delta) -> Result<Gs=
pMessage<'_>> {
>          }
>          .map(|(slice_1, slice_2)| (slice_1.as_flattened(), slice_2.as_fl=
attened()))?;
> =20
> -        // Extract the `GspMsgElement`.
> -        let (header, slice_1) =3D GspMsgElement::from_bytes_prefix(slice=
_1).ok_or(EIO)?;
> +        // Bytes the GSP has published so far.
> +        let readable_len =3D slice_1.len() + slice_2.len();
> +
> +        // Extract the `QueueElementHeader`.
> +        let (header, slice_1) =3D QueueElementHeader::ref_from_prefix(sl=
ice_1).map_err(|_| EIO)?;
> =20
> -        // Validate checksum after truncating the message to its exact l=
ength.
> -        if Cmdq::calculate_checksum(
> -            SBufferIter::new_reader([header.as_bytes(), slice_1, slice_2=
])
> -                .take(header.msg_length()),
> -        ) !=3D 0
> -        {
> -            dev_err!(&self.dev, "GSP receive: bad checksum\n");
> +        header.validate().inspect_err(|_| {
> +            dev_err!(&self.dev, "GSP receive: bad queue element header\n=
");
> +        })?;
> +
> +        if header.element_len() > readable_len {
> +            dev_err!(
> +                &self.dev,
> +                "GSP receive: element larger than the readable area\n"
> +            );
>              return Err(EIO);
>          }
> =20
> -        Ok(GspMessage {
> -            header,
> -            contents: (slice_1, slice_2),
> -        })
> +        // Trim the message slices to the length given in the queue elem=
ent header.
> +        let contents =3D
> +            trim_message_slice((slice_1, slice_2), header.message_len())=
.inspect_err(|_| {
> +                dev_err!(
> +                    &self.dev,
> +                    "GSP receive: read area shorter than the message\n"
> +                );
> +            })?;
> +
> +        Ok(GspMessage { header, contents })
>      }

[ ... ]

> @@ -682,14 +677,25 @@ fn consume_element<R>(
>          f: impl FnOnce(GspParsedMessage<'_>) -> R,
>      ) -> Result<R> {
>          let message =3D self.wait_for_msg(timeout)?;
> -        let elem_count =3D u32::try_from(message.header.msg_length().div=
_ceil(GSP_PAGE_SIZE))
> -            .map_err(|_| {
> -                dev_err!(&self.dev, "GSP receive: message length overflo=
w\n");
> -                EIO
> -            })?;
> +        let elem_count =3D message.header.element_count();

[Severity: Medium]
Can concurrent DMA modification of QueueElementHeader after validation
panic driver_read_area() or livelock drain()?

QueueElementHeader::ref_from_prefix() borrows the header directly from
device-writable coherent DMA memory, so mctp_payload_size is re-read in
validate(), element_len(), and again in consume_element() via
element_count().  If a non-conforming GPU increases mctp_payload_size
after wait_for_msg(), advance_cpu_read_ptr() can push cpu_read_ptr past
last_gsp_write_ptr; on the next driver_read_area() call,
gspq_readable_slots() wraps to near u32::MAX and panics in io_project!.

Conversely, clearing mctp_payload_size to 0 before element_count() leaves
cpu_read_ptr unchanged and livelocks CmdqInner::drain() under the queue
mutex, and GmcApiHeader in gmc.rs is similarly borrowed in place from DMA
memory.  Copying the headers once by value before validation and clamping
gspq_readable_slots() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-r000-sw=
itch-v4-0-5bdb5cfe3d4a@nvidia.com?part=3D15
