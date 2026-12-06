<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_dieuchinhbanhang">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				
				
				<table class="ttinnnt_table">
				<tr>
				<td class="align-c" colspan="2">
					<br/>		
		<b>
						PHỤ LỤC 8</b>
						<br/> (Ban hành kèm theo Thông tư số 92/2019/TT-BTC ngày 31/12/2019 của Bộ trưởng Bộ Tài chính) 
						
					</td>
				</tr>
				<tr>
					<td class="align-c" rowSpan="2">
					<b><xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></b>
					
					<br/>-------------------
					 <br/>V/v <xsl:value-of select="$tkchinh/tenLoaiThayDoi"/> việc bán hàng hoàn thuế GTGT cho người nước ngoài
					</td>
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
														
					</td>
					
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
					</td>
				</tr>
				
				<tr>
					<td class="align-c" colspan="2">
					
					Kính gửi: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/tenCQTNoiNop"/>
					</td>
				</tr>
				
				<table class="ttinnnt_table">
				<tr>
					<td colspan="4">
						<b>Tên doanh nghiệp</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
				</tr>
				<tr>
					<td colspan="4">
						<b>Mã số thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
				<tr>
					<td>
						<b/> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
					</td>
				</tr>
				
				<tr>
					<td>
						<b/> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
					</td>
					<td>
						<b/>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
					</td>
					<td colspan="2">
						<b/> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
					</td>
				</tr>
				
			</table>
			
			</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_dangkybanhang">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				
			</tr>
			<tr>
				
				<td width="20%">
					<br/> <br/>
					
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI ĐẠI DIỆN PHÁP LUẬT CỦA DOANH NGHIỆP</b>
					<br/>
					<i> (ký tên, đóng dấu)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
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
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="''"/>
		<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader_01_dieuchinhbanhang">
		<xsl:with-param name="mauTKhai" select="'Mẫu 2.10'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'THÔNG BÁO  Về việc thực hiện hợp đồng dịch vụ với đại lý thuế'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
			<td>Giấy chứng nhận đăng ký kinh doanh số: <xsl:value-of select="$tkchinh/soGiayTo"/>, Ngày cấp: <td class="align-c"><xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayCap,'dd/mm/yyyy')"/></td>, Cơ quan cấp: <xsl:value-of select="$tkchinh/coQuanCap"/></td><br/> 
            <br/>Ngành nghề kinh doanh: <xsl:value-of select="$tkchinh/ten_NganhNghe"/>
			<br/>Ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay,'dd/mm/yyyy')"/>,  <xsl:value-of select="$ttkthue/NNT/tenNNT"/> đã được <xsl:value-of select="$tkchinh/tenCQT"/> công nhận là doanh nghiệp bán hàng hoàn thuế giá trị gia tăng đối với hàng hóa của người nước ngoài mua tại Việt Nam mang theo khi xuất cảnh
			<br>  </br> Nay, do <xsl:value-of select="$tkchinh/do"/> đề nghị <xsl:value-of select="$tkchinh/tenCQT"/>:  <xsl:value-of select="$tkchinh/tenLoaiThayDoi"/>
			<br/><td>1. Thông tin <xsl:value-of select="$tkchinh/tenLoaiThayDoi"/></td>
						       <table class="tkhai_table">
									<tr>
										<td class="align-c"><b>STT</b></td>								
										<td class="align-c"><b>Tên chi nhánh/cửa hàng/cửa hàng đại lý </b></td>
										<td class="align-c"><b>Mã số thuế</b></td>
										<td class="align-c"><b>Địa chỉ thuế</b></td>
										<td class="align-c"><b>Kinh doanh mặt hàng</b></td>
										<td class="align-c"><b>Thông tin chữ ký số</b></td>
										<td class="align-c"><b>Số điện thoại</b></td>
										<td class="align-c"><b>Fax</b></td>
										<td class="align-c"><b>eMail</b></td>
									
										
									</tr>
						<xsl:for-each select="$tkchinh/TTDieuChinhChamdut/ChitietTTDieuChinhChamDut">
								<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="tenCuaHang"/></td>
								
								<td class="align-c"><xsl:value-of select="mst"/></td>
								<td class="align-c"><xsl:value-of select="diaChi"/>, <xsl:value-of select="tenXaPhuong"/>, <xsl:value-of select="tenTinh"/></td>
								
								<td class="align-c"><xsl:value-of select="matHangKinhDoanh"/></td>
							    <td class="align-c"><xsl:value-of select="thongTinCKS"/></td>
								<td class="align-c"><xsl:value-of select="dienThoai"/></td>
								<td class="align-c"><xsl:value-of select="fax"/></td>
								<td class="align-c"><xsl:value-of select="email"/></td>
								
								</tr>
	         		</xsl:for-each>	
					
					
                      </table>
					  <td>Được <xsl:value-of select="$tkchinh/tenLoaiThayDoi"/> việc bán hàng hoàn thuế giá trị gia tăng đối với hàng hóa của người nước ngoài mua tại Việt Nam mang theo khi xuất cảnh theo quy định tại Thông tư số 72/2014/TT-BTC  ngày 30/5/2014, Thông tư 92/2019/TT-BTC ngày 31/12/2019 của Bộ trưởng  Bộ Tài chính</td><br/>
					 <br/>  <td><xsl:value-of select="$ttkthue/NNT/tenNNT"/> cam kết thực hiện và chịu trách nhiệm trước pháp luật về cam kết này</td><br/> 
            <br/><xsl:value-of select="$ttkthue/NNT/tenNNT"/> kính đề nghị <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/tenCQTNoiNop"/> điều chỉnh <xsl:value-of select="$tkchinh/dieuChinh"/> doanh nghiệp bán hàng hoàn thuế giá trị gia tăng cho người nước ngoài xuất cảnh.
								
                      
		</div>	
		</div>
		<xsl:call-template name="tkhaiFooter_01_dangkybanhang">
	</xsl:call-template>
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>