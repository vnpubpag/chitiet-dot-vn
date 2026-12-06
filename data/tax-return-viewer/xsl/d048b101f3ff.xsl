<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:variable name="ttchunghddt1" select="BCTHSDBLai/DLBCTHSDBLai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt1/KDLieu"/><xsl:param name="kieuKyhddt" select="$ttchunghddt1/LKDLieu"/><xsl:param name="kyKKhaihddttn" select="BCTHSDBLai/DLBCTHSDBLai/TTChung/KTThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:template name="tkhaiHeader-BC21_BLP">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<b><xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></b>
					
					<br/>-------------------
					<!--  <br/>Số: <xsl:value-of select="$tkchinh/Header/tenNNT_so"/> -->
					</td>
					<td style="width:60%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập - Tự do - Hạnh phúc</b>
						<br/>-------------------
						<br/>
														
					</td>
					<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<!-- <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span> -->
							</div>
						</div>
					</td>
				</tr>
				<!-- <tr>
					<td class="align-c" colspan="2">
					
					<xsl:value-of select="$tkchinh/diaDanh"/>,&#160;ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
					</td>
				</tr> -->
				<tr>
                    <td class="align-c" colspan="2">
                        <b/> <xsl:value-of select="$tkchinh/diaDanh"/>, <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>	
                       
                    </td>
                </tr>
				<tr>
					<td class="align-c" colspan="2"><b>BÁO CÁO MẤT, CHÁY BIÊN LAI THU TIỀN PHẠT</b> 
					</td>
				</tr>
				<!-- <tr>
					<td class="align-c" colspan="2">
					
					Kính gửi: <xsl:value-of select="$tkchinh/Header/kinhGui"/>
					</td>
				</tr> -->
				<!-- <tr>
				<td colspan="2">
				&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;Căn cứ Thông tư số 10/2021/TT-BTC ngày 26/01/2021 của Bộ Tài chính hướng dẫn quản lý hành nghề dịch vụ làm thủ tục về thuế; 
				</td>
				</tr> -->
				
				<!-- <tr>
				<td colspan="2">
				&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;Căn cứ hợp đồng số  <xsl:value-of select="$tkchinh/Header/so"/> ngày  <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/Header/ngay_thang_nam,'yyyy')"/> ký với <xsl:value-of select="$tkchinh/Header/ten_DaiLyThue"/>, mã số thuế <xsl:value-of select="$tkchinh/Header/mst_DaiLyThue"/>
				</td>
				</tr> -->
				<!-- <tr>
				<td colspan="2">
				&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;&#160;<xsl:value-of select="$ttkthue/NNT/tenNNT"/>, mã số thuế <xsl:value-of select="$ttkthue/NNT/mst"/>, số điện thoại:<xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/> thông báo cơ quan thuế về việc thực hiện/tạm dừng/chấm dứt hợp đồng/dịch vụ làm thủ tục về thuế như sau:
				</td>
				</tr> -->
				
				
			</table>
			</table>
			<br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>1. Tên tổ chức, cá nhân làm mất, cháy biên lai: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>2. Mã số thuế (nếu có): <xsl:value-of select="$ttkthue/NNT/mst"/></b>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>3. Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></b>
                                </td>
                            </tr>
                        </table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BC21-BLai_phat">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<!-- <div>Đơn vị cam kết: Việc khai báo trên là đúng sự thật, nếu phát hiện khai sai đơn vị xin chịu trách nhiệm trước pháp luật./.</div><br/> -->
        <table>
	        <colgroup>
				<col width="200px"/>
				<col width="200px"/>
				<col width="200px"/>
			</colgroup>
	            <tr>
	                <td><b><i><u/></i></b></td>
	                <td/>
					<td class="align-c"><i>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/></i></td>
				</tr>
				<tr>
                    <td><i/></td>
	                <td/>					
					<td class="align-c"><b>THỦ TRƯỞNG ĐƠN VỊ</b></td>
				</tr>
				<tr>
                    <td><i/></td>
	                <td/>						
					<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ tên)</i>
					</td>
				</tr>
				<tr>
                    <td/>
	                <td/>						
					<td class="align-c"><xsl:value-of select="$tkchinh/thuTruongDonVi"/></td>
				</tr>
		</table>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<!-- <xsl:variable name="moTaBieuMau" select="''" /> -->
		 <xsl:call-template name="tkhaiHeader-BC21_BLP">
		<xsl:with-param name="mauTKhai" select="'BC21/BLP'"/>
		<!-- <xsl:with-param name="moTaBieuMau"   select="$moTaBieuMau"/> -->
		<!-- <xsl:with-param name="ghuchuTK"   select="''"/> -->
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
            <div>Căn cứ Biên bản mất, cháy biên lai.</div>
            <div>Hồi <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyBienLai,'hh')"/> giờ <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyBienLai,'mi')"/> ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyBienLai,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyBienLai,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyBienLai,'yyyy')"/>, <xsl:value-of select="$ttkthue/NNT/tenNNT"/> xảy ra việc mất, cháy biên lai như sau: </div><br/>
            <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Tên loại biên lai</b></td>
							<td class="align-c"><b>Ký hiệu mẫu biên lai</b></td>
							<td class="align-c"><b>Ký hiệu biên lai</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Đến số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							<td class="align-c"><b>Liên biên lai</b></td>
							<td class="align-c"><b>Ghi chú</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8)</b></td>
							<td class="align-c"><b>(9)</b></td>
						</tr>
                        <xsl:for-each select="$tkchinh/BKeBLaiMatChay/ChiTietBKeBLaiMatChay">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="tenLoaiBienLai"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuMauBienLai"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuBienLai"/></td>
								<td class="align-c"><xsl:value-of select="tuSo"/></td>
								<td class="align-c"><xsl:value-of select="denSo"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soLuong)"/></td>
								<td class="align-c"><xsl:value-of select="lienBLai"/></td>
								<td class="align-c"><xsl:value-of select="ghiChu"/></td>
							</tr>
						</xsl:for-each>
			</table>
		<br/><div>Lý do mất, cháy biên lai: <xsl:value-of select="$tkchinh/lyDoMatChayBLai"/></div>
		<table style="page-break-inside: avoid;width:100%">
		<tr>
		<td>	  
	<xsl:call-template name="tkhaiFooter-BC21-BLai_phat"/>  
		<div id="sigDiv"/>
		</td>
		</tr>
		</table>
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>