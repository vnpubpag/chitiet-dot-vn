<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader_05DK_TH">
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
					<td class="align-c"><b>TỜ KHAI ĐĂNG KÝ THUẾ TỔNG HỢP CỦA CÁ NHÂN CÓ THU NHẬP TỪ TIỀN LƯƠNG, TIỀN CÔNG</b> 
					</td>
				</tr>
				<tr>
					<td class="align-c"><i>(Dùng cho cơ quan chi trả thu nhập đăng ký cho cá nhân có ủy quyền)</i> 
					</td>
				</tr>
				<tr>
					<td class="mtatentkhai">
						<div style="width:80% ">
							<xsl:value-of select="$ghuchuTK"/>
						</div>
					</td>
				</tr>
				<tr>
				     <td class="align-c">Đăng ký thuế: [<xsl:if test="$tkchinh/dangKyThue = 'true' or $tkchinh/dangKyThue = '1'">x</xsl:if>]                    
				     Thay đổi thông tin đăng ký thuế: [<xsl:if test="$tkchinh/thayDoiTTin = 'true' or $tkchinh/thayDoiTTin = '1'">x</xsl:if>] </td>
			</tr>
							
			</table>
			<br/>
						
			<table class="ttinnnt_table">
				<tr>
					<td colspan="3">1. Tên cơ quan chi trả thu nhập: <xsl:value-of select="$ttkthue/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">2. Mã số thuế: <xsl:value-of select="$ttkthue/mst"/>
					</td>
				</tr>
				<tr>
					<td>3. Cơ quan thuế quản lý: <xsl:value-of select="$ttkthue/tenCQTQuanLy"/>
					</td>
				</tr>
<tr>
					<td>4. Thông tin đăng ký thuế/thông tin thay đổi của cá nhân có ủy quyền như sau:
					</td>
				</tr>
			</table>
		</div>
		
	</xsl:template>
 <xsl:template name="tkhaiFooter_05DK_TH">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi xin cam đoan những nội dung trong bản kê khai này là đúng theo thông tin đăng ký thuế/thông tin thay đổi của cá nhân đã ủy quyền và chịu trách nhiệm trước pháp luật về những nội dung đã kê khai./. </span>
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
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/>/<xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/>/<xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></i>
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
					<b>CƠ QUAN CHI TRẢ THU NHẬP hoặc ĐẠI DIỆN HỢP <br/> PHÁP CỦA CƠ QUAN CHI TRẢ THU NHẬP  </b>
					<br/>
					<i> Ký, ghi rõ họ tên và đóng dấu (nếu có)</i>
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
		</div>
		<div>
		<u>Ghi chú</u>:  Cơ quan chi trả thu nhập chỉ tích vào 1 trong 2 chỉ tiêu “Đăng ký thuế” hoặc “Thay đổi thông tin đăng ký thuế” tương ứng với hồ sơ ủy quyền của cá nhân là hồ sơ đăng ký thuế lần đầu hoặc hồ sơ thay đổi thông tin đăng ký thuế.
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 90/2026/TT-BTC ngày 30/06/2026 của Bộ Trưởng Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_05DK_TH">
		<xsl:with-param name="mauTKhai" select="'05-ĐKT-TH'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
            <div class="content">
            
          	
				<table class="tkhai_table">
					<tr>
						<td class="align-c" rowspan="2"> <b>STT</b></td>
						<td class="align-c" rowspan="2"><b>Họ và tên người nộp thuế</b></td>
						<td class="align-c" rowspan="2"><b>Mã số thuế-nếu có (ghi trong trường hợp thay đổi thông tin)</b></td>
						<td class="align-c" rowspan="2"><b>Ngày, tháng, năm sinh</b></td>
						<td class="align-c" rowspan="2"><b>Giới tính</b></td>
						<td class="align-c" rowspan="2"><b>Quốc tịch</b></td>
						
						<td class="align-c" colspan="4"><b>Số định danh cá nhân/Hộ chiếu</b></td>
						<td class="align-c" colspan="4"><b>Địa chỉ nơi thường trú</b></td>
						<td class="align-c" colspan="3"><b>Địa chỉ hiện tại</b></td>
						<td class="align-c" rowspan="2"><b>Điện thoại liên hệ</b></td>
						<td class="align-c" rowspan="2"><b>Email</b></td>
					</tr>
				
					
					<tr>
						<td class="align-c"><b>Số định danh cá nhân</b></td>
						<td class="align-c"><b>Số Hộ chiếu</b></td>
						<td class="align-c"><b>Ngày cấp Hộ chiếu</b></td>
						<td class="align-c"><b>Nơi cấp Hộ chiếu</b></td>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã/phường/đặc khu</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
						<td class="align-c"><b>Quốc gia</b></td>
						<td class="align-c"><b>Số nhà/ đường phố</b></td>
						<td class="align-c"><b>Xã/phường/đặc khu</b></td>
						<td class="align-c"><b>Tỉnh, thành phố</b></td>
					</tr>
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
						<td class="align-c">(6)</td>
						
						<td class="align-c">(7)</td>
						<td class="align-c">(8)</td>
						<td class="align-c">(9)</td>
						<td class="align-c">(10)</td>
						<td class="align-c">(11)</td>
						<td class="align-c">(12)</td>
						<td class="align-c">(13)</td>
						<td class="align-c">(14)</td>
						<td class="align-c">(15)</td>
						<td class="align-c">(16)</td>
						<td class="align-c">(17)</td>
						<td class="align-c">(18)</td>
						<td class="align-c">(19)</td>
				
					</tr>
                    <xsl:for-each select="$tkchinh/DSachCNDangkyMST">
									<xsl:variable name="currentRows" select="position()"/>
						<tr>
							 <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 
							 <td class="align-l"><xsl:value-of select="ct08"/></td>
							 <td class="align-l"><xsl:value-of select="ct07"/></td>
							 <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ct09,'dd/mm/yyyy')"/></td>
							 <td class="align-c"><xsl:value-of select="ct10"/></td>
							 <td class="align-c"><xsl:value-of select="ct11"/></td>
							 
							 <td class="align-l"><xsl:value-of select="soDinhDanh"/></td>		 			
							
							 <td class="align-l">
							 <xsl:if test="ct12_ma!= '2080'">
								<xsl:value-of select="ct13"/>
							</xsl:if>
							 
							 </td>
							 
							 <td class="align-c">
							 <xsl:if test="ct12_ma!= '2080'">
								<xsl:value-of select="ihtkk:stringDatetime(ct14,'dd/mm/yyyy')"/>
							</xsl:if>
							 </td>
							 <td class="align-l">
							 <xsl:if test="ct12_ma!= '2080'">
								<xsl:value-of select="ct15_ten"/>
							</xsl:if>
							 </td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct18"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct21"/></td>
							
							 <td class="align-l"><xsl:value-of select="DChokhau/ct19"/></td>
							 <td class="align-l"><xsl:value-of select="DChokhau/ct22"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct23"/></td>
							 <td class="align-l"><xsl:value-of select="DCcutru/ct26"/></td>
							
							 <td class="align-l"><xsl:value-of select="DCcutru/ct24"/></td>
							 <td class="align-l"><xsl:value-of select="ct27"/></td>
							 <td class="align-l"><xsl:value-of select="ct28"/></td>
							</tr>
							</xsl:for-each>
						</table>
				 
				  
				  
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_05DK_TH"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>