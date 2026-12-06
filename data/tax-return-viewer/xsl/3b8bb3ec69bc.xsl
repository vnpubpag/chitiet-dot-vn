<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_20DKT">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table class="ttinnnt_table">
				<tr>
					<td style="width:80%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>-------------------------
            </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
							</div>
						</div>
					</td>
				</tr>
				<tr>
						<td class="tentkhai">
							TỜ KHAI ĐĂNG KÝ THUẾ						
							
						</td>
						
					</tr>
					<tr>
						<td class="align-c">							
							<i>(Dùng cho cá nhân có thu nhập từ tiền lương, tiền công trực tiếp đăng ký thuế, thay đổi thông tin người phụ thuộc)</i>
						</td>
					</tr>
				
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				
							
			</table>
			<br/>
						
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">1. Họ và tên cá nhân có thu nhập: <xsl:value-of select="$ttkthue/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">2. Mã số thuế: <xsl:value-of select="$ttkthue/mst"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">3. Địa chỉ cá nhân nhận thông báo mã số NPT: <xsl:value-of select="$tkchinh/diaChiNhanTB"/>
					</td>
				</tr>
				<tr>
					<td>4. Nơi đăng ký giảm trừ người phụ thuộc (tổ chức, cá nhân trả thu nhập/cơ quan quản lý): <xsl:value-of select="$tkchinh/NoiDangKyGiamTru/ten_CQT"/>
					</td>
				</tr>
				<tr>
					<td>5. Mã số thuế của tổ chức, cá nhân trả thu nhập (nếu có): <xsl:value-of select="$tkchinh/mst_ToChucCaNhan"/>
					</td>
				</tr>
				<tr>
					<td>6. Thông tin về người phụ thuộc và thông tin đăng ký giảm trừ gia cảnh như sau:
					</td>
				</tr>
			</table>
		</div>
		
	</xsl:template>
<xsl:template name="tkhaiFooter_20DKT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	
						
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./.</span>
	
	<div class="footer_div">
		
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					<br/> <br/>
					
				</td>
				<td colspan="1" width="30%">
					
					 <br/> <br/>
					
				</td>
					<td width="35%" class="align-c">
					<b>CÁ NHÂN CÓ THU NHẬP</b>
					<br/>
					<i>(Ký và ghi rõ họ tên)</i>
					</td>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
		
	</xsl:template>


<xsl:template match="/">
  <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
  <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
  <xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 90/2026/TT-BTC ngày 30/6/2026 của Bộ trưởng Bộ Tài chính'"/>

  <xsl:call-template name="tkhaiHeader_20DKT">
    <xsl:with-param name="mauTKhai" select="'20-ĐKT'"/>
    <xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
  </xsl:call-template>


				
  <div class="ndungtkhai_div">
    <div class="content">

   

      <!-- 6.1 - Đăng ký lần đầu: TTHC 1.008498 -->
      <xsl:if test="normalize-space($tkchinh/dangKyThue) = 'true' or normalize-space($tkchinh/dangKyThue) = '1'">
        <div style="font-weight:bold; margin-top:8px;">6.1. Người phụ thuộc chưa có MST, đăng ký thuế, đăng ký giảm trừ gia cảnh lần đầu</div>
        <table class="tkhai_table">
          <tr>
            <td class="align-c"><b>STT</b></td>
            <td class="align-c"><b>Họ và tên<br/>người phụ thuộc</b></td>
            <td class="align-c"><b>Ngày, tháng,<br/>năm sinh</b></td>
            <td class="align-c"><b>Quốc tịch</b></td>
            <td class="align-c"><b>Số định danh<br/>cá nhân</b></td>
            <td class="align-c"><b>Số Hộ chiếu</b></td>
            <td class="align-c"><b>Ngày cấp<br/>Hộ chiếu</b></td>
            <td class="align-c"><b>Nơi cấp<br/>Hộ chiếu</b></td>
            <td class="align-c"><b>Địa chỉ nơi<br/>thường trú</b></td>
            <td class="align-c"><b>Nơi ở<br/>hiện tại</b></td>
            <td class="align-c"><b>Quan hệ<br/>với NNT</b></td>
            <td class="align-c"><b>NPT mất năng lực<br/>hành vi dân sự</b></td>
            <td class="align-c"><b>NPT là người<br/>khuyết tật</b></td>
            <td class="align-c"><b>Tỷ lệ suy giảm<br/>khả năng lao động (%)</b></td>
            <td class="align-c"><b>Thu nhập bình quân<br/>tháng trong năm (đồng)</b></td>
            <td class="align-c"><b>Thời điểm bắt đầu<br/>tính giảm trừ<br/>(tháng/năm)</b></td>
            <td class="align-c"><b>Thời điểm kết thúc<br/>tính giảm trừ<br/>(tháng/năm)</b></td>
          </tr>
          <tr>
            <td class="align-c">(1)</td><td class="align-c">(2)</td><td class="align-c">(3)</td><td class="align-c">(4)</td>
            <td class="align-c">(5)</td><td class="align-c">(6)</td><td class="align-c">(7)</td><td class="align-c">(8)</td>
            <td class="align-c">(9)</td><td class="align-c">(10)</td><td class="align-c">(11)</td><td class="align-c">(12)</td>
            <td class="align-c">(13)</td><td class="align-c">(14)</td><td class="align-c">(15)</td><td class="align-c">(16)</td><td class="align-c">(17)</td>
          </tr>
          <xsl:for-each select="$tkchinh/DSachNPTDaCoMST">
            <xsl:variable name="currentRows" select="position()"/>
            <tr>
              <td class="align-c"><xsl:value-of select="$currentRows"/></td>
              <td class="align-l"><xsl:value-of select="ct2"/></td>
              <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct3,'dd/mm/yyyy')"/></td>
              <td class="align-c"><xsl:value-of select="ct5"/></td>
              <td class="align-l"><xsl:value-of select="soDinhDanh"/></td>
              <td class="align-c"><xsl:if test="CT6/ct6_ma != '2080'"><xsl:value-of select="CT6/ct6_soGiayTo"/></xsl:if></td>
              <td class="align-c"><xsl:if test="CT6/ct6_ma != '2080'"><xsl:value-of select="ihtkk:stringDatetime(CT6/ct6_ngayCap,'dd/mm/yyyy')"/></xsl:if></td>
              <td class="align-l"><xsl:if test="CT6/ct6_ma != '2080'"><xsl:value-of select="CT6/ct6_noiCap_ten"/></xsl:if></td>
              <td class="align-l">
                <xsl:if test="DCThuongTru/ct24_ma = '5050307'"><xsl:value-of select="DCThuongTru/ct21"/>, <xsl:value-of select="DCThuongTru/ct22"/></xsl:if>
                <xsl:if test="DCThuongTru/ct24_ma != '5050307'"><xsl:value-of select="DCThuongTru/ct21"/>, <xsl:value-of select="DCThuongTru/ct24"/>, <xsl:value-of select="DCThuongTru/ct22"/></xsl:if>
              </td>
              <td class="align-l">
                <xsl:if test="DCHienTai/ct28_ma = '5050307'"><xsl:value-of select="DCHienTai/ct25"/>, <xsl:value-of select="DCHienTai/ct26"/></xsl:if>
                <xsl:if test="DCHienTai/ct28_ma != '5050307'"><xsl:value-of select="DCHienTai/ct25"/>, <xsl:value-of select="DCHienTai/ct28"/>, <xsl:value-of select="DCHienTai/ct26"/></xsl:if>
              </td>
              <td class="align-l"><xsl:value-of select="ct7"/></td>
              <td class="align-c"><xsl:if test="nPTMatNangLuc = true() or nPTMatNangLuc = 1">x</xsl:if></td>
              <td class="align-c"><xsl:if test="nPTKhuyetTat = true() or nPTKhuyetTat = 1">x</xsl:if></td>
              <td class="align-c"><xsl:value-of select="tyLeSuyGiam"/></td>
              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thuNhapBQThang)"/></td>
              <td class="align-c"><xsl:value-of select="tuThangGiamTru"/></td>
              <td class="align-c"><xsl:value-of select="denThangGiamTru"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </xsl:if>

      <!-- 6.2 - Thay đổi thông tin: TTHC 1.008503 -->
      <xsl:if test="normalize-space($tkchinh/thayDoiTTin) = 'true' or normalize-space($tkchinh/thayDoiTTin) = '1'">
        <div style="font-weight:bold; margin-top:8px;">6.2. Người phụ thuộc đã có MST, thay đổi thông tin đăng ký thuế hoặc thay đổi thông tin giảm trừ gia cảnh</div>
        <table class="tkhai_table">
          <tr>
            <td class="align-c"><b>STT</b></td>
            <td class="align-c"><b>Họ và tên người phụ thuộc</b></td>
            <td class="align-c"><b>Ngày, tháng, năm sinh</b></td>
            <td class="align-c"><b>Mã số thuế</b></td>
            <td class="align-c"><b>Quốc tịch</b></td>
            <td class="align-c"><b>Số định danh cá nhân</b></td>
            <td class="align-c"><b>Số Hộ chiếu</b></td>
            <td class="align-c"><b>Ngày cấp Hộ chiếu</b></td>
            <td class="align-c"><b>Nơi cấp Hộ chiếu</b></td>
            <td class="align-c"><b>Địa chỉ nơi thường trú</b></td>
            <td class="align-c"><b>Nơi ở hiện tại</b></td>
            <td class="align-c"><b>Quan hệ với NNT</b></td>
            <td class="align-c"><b>NPT mất năng lực hành vi dân sự</b></td>
            <td class="align-c"><b>NPT là người khuyết tật</b></td>
            <td class="align-c"><b>Tỷ lệ suy giảm khả năng lao động (%)</b></td>
            <td class="align-c"><b>Thu nhập bình quân tháng trong năm (đồng)</b></td>
            <td class="align-c"><b>Thời điểm bắt đầu tính giảm trừ (tháng/năm)</b></td>
            <td class="align-c"><b>Thời điểm kết thúc tính giảm trừ (tháng/năm)</b></td>
          </tr>
          <tr>
            <td class="align-c">(1)</td><td class="align-c">(2)</td><td class="align-c">(3)</td><td class="align-c">(4)</td><td class="align-c">(5)</td>
            <td class="align-c">(6)</td><td class="align-c">(7)</td><td class="align-c">(8)</td><td class="align-c">(9)</td><td class="align-c">(10)</td>
            <td class="align-c">(11)</td><td class="align-c">(12)</td><td class="align-c">(13)</td><td class="align-c">(14)</td><td class="align-c">(15)</td>
            <td class="align-c">(16)</td><td class="align-c">(17)</td><td class="align-c">(18)</td>
          </tr>
          <xsl:for-each select="$tkchinh/DSachNPTDaCoMST">
            <xsl:variable name="currentRows" select="position()"/>
            <tr>
              <td class="align-c"><xsl:value-of select="$currentRows"/></td>
              <td class="align-l"><xsl:value-of select="ct2"/></td>
              <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct3,'dd/mm/yyyy')"/></td>
              <td class="align-l"><xsl:value-of select="ct4"/></td>
              <td class="align-c"><xsl:value-of select="ct5"/></td>
              <td class="align-l"><xsl:value-of select="soDinhDanh"/></td>
              <td class="align-c"><xsl:if test="CT6/ct6_ma != '2080'"><xsl:value-of select="CT6/ct6_soGiayTo"/></xsl:if></td>
              <td class="align-c"><xsl:if test="CT6/ct6_ma != '2080'"><xsl:value-of select="ihtkk:stringDatetime(CT6/ct6_ngayCap,'dd/mm/yyyy')"/></xsl:if></td>
              <td class="align-l"><xsl:if test="CT6/ct6_ma != '2080'"><xsl:value-of select="CT6/ct6_noiCap_ten"/></xsl:if></td>
              <td class="align-l">
                <xsl:if test="DCThuongTru/ct24_ma = '5050307'"><xsl:value-of select="DCThuongTru/ct21"/>, <xsl:value-of select="DCThuongTru/ct22"/></xsl:if>
                <xsl:if test="DCThuongTru/ct24_ma != '5050307'"><xsl:value-of select="DCThuongTru/ct21"/>, <xsl:value-of select="DCThuongTru/ct24"/>, <xsl:value-of select="DCThuongTru/ct22"/></xsl:if>
              </td>
              <td class="align-l">
                <xsl:if test="DCHienTai/ct28_ma = '5050307'"><xsl:value-of select="DCHienTai/ct25"/>, <xsl:value-of select="DCHienTai/ct26"/></xsl:if>
                <xsl:if test="DCHienTai/ct28_ma != '5050307'"><xsl:value-of select="DCHienTai/ct25"/>, <xsl:value-of select="DCHienTai/ct28"/>, <xsl:value-of select="DCHienTai/ct26"/></xsl:if>
              </td>
              <td class="align-l"><xsl:value-of select="ct7"/></td>
              <td class="align-c"><xsl:if test="nPTMatNangLuc = true() or nPTMatNangLuc = 1">x</xsl:if></td>
              <td class="align-c"><xsl:if test="nPTKhuyetTat = true() or nPTKhuyetTat = 1">x</xsl:if></td>
              <td class="align-c"><xsl:value-of select="tyLeSuyGiam"/></td>
              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(thuNhapBQThang)"/></td>
              <td class="align-c"><xsl:value-of select="tuThangGiamTru"/></td>
              <td class="align-c"><xsl:value-of select="denThangGiamTru"/></td>
            </tr>
          </xsl:for-each>
        </table>
      </xsl:if>

      

      <br/>
      <table style="page-break-inside: avoid;">
        <tr><td><xsl:call-template name="tkhaiFooter_20DKT"/><br/><div id="sigDiv"/></td></tr>
      </table>
    </div>
  </div>
</xsl:template>
</xsl:stylesheet>