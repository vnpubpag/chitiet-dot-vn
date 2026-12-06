<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_NDAN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25% ; vertical-align: top;" rowSpan="5" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			<table>
				<tr>
					<td style="width:50%;text-align:center">
							<b><xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
							<br/>────────────<br/>
					</td>
					<td style="width:50%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>────────────<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center">
						<xsl:if test="$tkchinh/SoDeNghiNopDan">									
                            Số: <xsl:value-of select="$tkchinh/SoDeNghiNopDan"/>
						</xsl:if>
						<br/>V/v đề nghị nộp dần tiền thuế nợ
					</td>
					<td style="width:50%;text-align:center">
							<i>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/>								
                                tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm 
                                <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
							</i>
					</td>
				</tr>
			</table>
		</div><br/>

	</xsl:template>
 <xsl:template name="tkhaiFooter_01_NDAN">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<div class="footer_div">
			<table>
				<tr>
					<td width="50%"/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td style="width:50%;text-align:center">
						<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
						<br/>
						<i>Ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td style="width:50%;text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					<td style="width:50%;text-align:center"/>
					<td style="width:50%;text-align:center">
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
			<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
			<xsl:call-template name="tkhaiHeader_01_NDAN">
				<xsl:with-param name="mauTKhai" select="'01/NDAN'"/>
				<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			</xsl:call-template>
	    		
		<div style="width:90%;padding-top: 6pt;text-align:center">Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>
		
		<div style="padding-top: 6pt">          Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
		
		<div style="padding-top: 6pt">          Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></div>
		
		<div style="padding-top: 6pt">          Địa chỉ nhận thông báo: <xsl:value-of select="$tkchinh/dia_ChiNhanTB"/></div>
		
		<div style="padding-top: 6pt">          Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
		          E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/></div>	
		
		<div style="padding-top: 6pt;text-align:justify">          Căn cứ quy định tại Điều 66 Thông tư số 80/2021/TT-BTC ngày 29 tháng 09 năm 2021 
		của Bộ trưởng Bộ Tài chính;</div>
		
		<div style="padding-top: 6pt;text-align:justify">          Căn cứ thư bảo lãnh số <xsl:value-of select="$tkchinh/so_ThuBaoLanh"/> 
		ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_ThuBaoLanh,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_ThuBaoLanh,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_ThuBaoLanh,'yyyy')"/> của <xsl:value-of select="$tkchinh/ten_ToChucBaoLanh"/>;</div>
		
		<div style="padding-top: 6pt">          Tính đến ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_TongTienNoThue,'dd')"/> 
		tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_TongTienNoThue,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngay_TongTienNoThue,'yyyy')"/>, <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
		có tổng số tiền thuế nợ là: <xsl:value-of select="ihtkk:formatNumber($tkchinh/tong_TienNoThue)"/> đồng.</div>
		
		<div style="padding-top: 6pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> đề nghị nộp dần tiền thuế nợ theo từng tháng, từ 
		ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/tu_NgayDeNghiNopDan,'dd')"/> 
		tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/tu_NgayDeNghiNopDan,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/tu_NgayDeNghiNopDan,'yyyy')"/> đến ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/den_NgayDeNghiNopDan,'dd')"/> 
		tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/den_NgayDeNghiNopDan,'mm')"/> 
		năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/den_NgayDeNghiNopDan,'yyyy')"/>, cụ thể như sau:</div>
		
		<div class="ndungtkhai_div">
            <div class="content">
               <div class="align-r">Đơn vị tiền: Đồng Việt Nam</div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"><b>STT</b></td>
						<td class="align-c"><b>Kỳ nộp dần</b></td>
						<td class="align-c"><b>Khoản tiền thuế nợ được nộp dần</b></td>
						<td class="align-c"><b>Tiểu mục</b></td>
						<td class="align-c"><b>Số tiền nộp dần theo tháng</b></td>
						<td class="align-c"><b>Thời hạn nộp dần </b></td>
						<td class="align-c"><b>Ghi chú</b></td>
					</tr>				
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
						<td class="align-c">(6)</td>
						<td class="align-c">(7)</td>
					</tr>
					<xsl:for-each select="$tkchinh/DeNghiNopDanTheoThang/CTietDeNghiNopDan">
						<xsl:variable name="currentRows1" select="position()"/>	
					    <xsl:for-each select="NDungKyNopDan/CTietNopDanTheoThang">
					    		<xsl:variable name="currentRows2" select="position()"/>	
					        <xsl:if test="$currentRows2 = 1">
					        <tr>
						          <td rowspan="{last()+1}" class="align-c"><xsl:value-of select="$currentRows1"/></td>
						          <td rowspan="{last()+1}" class="align-l">
						            <xsl:value-of select="ancestor::CTietDeNghiNopDan[1]/ky_NopDan"/>
						          </td>
						          <td class="align-l">Tổng cộng</td>
						          <td/>
								  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ancestor::NDungKyNopDan[1]/tong_SoTienNopDanTheoThang)"/></td>
								  <td/>
								  <td/>
							 </tr>
					        </xsl:if>
					          <tr>
					        	<td class="align-j"><xsl:value-of select="ten_LoaiThue"/></td>
								<td class="align-c"><xsl:value-of select="ma_TieuMuc"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_TienNopDan)"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thoi_HanNop,'dd/mm/yyyy')"/></td>
								<td class="align-j"><xsl:value-of select="ghi_Chu"/></td>
					          </tr>
					       
					    </xsl:for-each>
					  </xsl:for-each>
					<tr>
						<td/>
						<td colspan="3" class="align-c"><b>Tổng cộng</b></td>
						<td class="align-r">
							<b><xsl:value-of select="ihtkk:formatNumber($tkchinh/DeNghiNopDanTheoThang/tong_SoTienDeNghi)"/></b>
						</td>						
						<td/>
						<td/>
					</tr>
				</table>
			</div>		
		</div><br/>	
		
		<div style="text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> cam kết nộp đầy đủ số tiền thuế nợ 
		phải nộp dần theo tháng và số tiền chậm nộp phát sinh (nếu có) đúng thời hạn quy định.</div>
		
		<div style="padding-top: 6pt">          Tài liệu gửi kèm:</div>
		<div><xsl:for-each select="$tkchinh/TaiLieuGuiKem/TaiLieu">
				<xsl:variable name="currentRows1" select="position()"/>																
				<div style="padding-top: 4pt;text-align:justify">          (<xsl:value-of select="$currentRows1"/>) <xsl:value-of select="tenTaiLieu"/></div>													 
			</xsl:for-each>
		</div>
		
		<xsl:call-template name="tkhaiFooter_01_NDAN"/>
			<table style="page-break-inside: avoid;">
				<tr>
					<td>
						<div id="sigDiv"/>
					</td>
				</tr>
			</table>
	</xsl:template>		
</xsl:stylesheet>