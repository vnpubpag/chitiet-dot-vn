<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếễọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỄỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader_PL_01_TT146">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        	
        <xsl:param name="ghiChuPL"/>
		<xsl:variable name="kieuKy_">
           <xsl:value-of select="'K'"/>
       </xsl:variable>
        
        <div class="header_div">			
            <table class="tb_header">
			
			<!-- mới -->
			<tr>
			<td class="align-l">
			<b>             BỘ TÀI CHÍNH</b>
			</td>
			</tr>
		<tr>
            <td class="align-c" style="width:80%">
                <b>Phụ lục số 01:</b>
            </td>
            
			 
        </tr>
		 <tr>
                <td class="bketitle">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
				
          </tr>
        
        <tr>
            <td class="align-c">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
				<br/>
				<br/>
            </td>
        </tr>
		
		</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_PL01_TT146">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkpl01" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu"/>
	<br/>
	<div class="footer_div">
		<table width="100%">
		<tr>
				<td width="25%">
					<br/>
					

				</td>
				<td width="25%"/>
				<td width="25%"/>
				<td width="25%" class="align-c">
				<br/>
				
				</td>
				
		</tr>
		
			<tr>
				
				<td width="25%" class="align-c">
				
					<b>GIÁM ĐỐC</b>				
					<br/><i>(Ký, ghi rõ họ tên)</i><br/>	
					 
				</td>
				<td width="25%" class="align-c">
					<b>KẾ TOÁN</b>
					<br/>
					<i> (Ký, ghi rõ họ tên)</i>
					</td>
				
					<td width="25%" class="align-c">
					<b>THỦ QUỸ</b>
					<br/>
					<i> (Ký, ghi rõ họ tên)</i>
					</td>
				<td width="25%" class="align-c">
					<b>KHO QUỸ</b>
					<br/>
					<i> (Ký, ghi rõ họ tên)</i>
					</td>
				
			</tr>
		
			<tr>
				
				<td width="25%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$tkpl01/giamDoc"/>
					</td>
				<td width="25%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$tkpl01/keToan"/>
				</td>
				<td width="25%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$tkpl01/thuQuy"/>
				</td>
				<td width="25%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$tkpl01/khoQuy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 146/2017/TT-BTC ngày 29/12/ 2017 của Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="'Ban hành kèm theo Thông tư số 146/2017/TT-BTC ngày 29/12/ 2017 của Bộ Tài chính'"/>
	  <!-- Phụ lục 01-Phieu tong hop doanh thu TT146/2017 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146"/>	
		<xsl:variable name="pl01_TT146" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146"/>
		<xsl:call-template name="tkhaiHeader_PL_01_TT146">
			<xsl:with-param name="mauTKhai" select="'PL01-TT146'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'PHIẾU TỔNG HỢP DOANH THU'"/>
			<xsl:with-param name="ghiChuPL" select="'(Ban hành kèm theo Thông tư số 146/2017/TT-BTC ngày 29/12/ 2017 của Bộ Tài chính)'"/>
		</xsl:call-template>
				
        <div class="ndungtkhai_div">
		<table with="100%">
							<tr colspan="3">
								<td>
									             <b>Tên doanh nghiệp</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td>
									             <b>Mã số thuế</b>: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
									                        
									Liên: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/lien"/>
									                        
									Ký hiệu: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/kiHieu"/>
								</td>
								
							</tr>
							<tr colspan="3">
								<td>
									             Ngày <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/ngay,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/ngay,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/ngay,'yyyy')"/>
								</td>
							</tr>
							<tr colspan="3">
								<td>
									             Điểm kinh doanh casino: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/diaDiem"/>
								</td>
							</tr>
							<tr colspan="3">
								<td class="align-r">
									<i> Đơn vị tính: VNĐ</i>
								</td>
							</tr>
		</table>
		<table class="tkhai_table" with="100%">		
			
				
					<tr>
						   <td class="align-c"><b>Số bàn/máy</b></td>
						   <td class="align-c"><b>Số tiền thu được trừ (-) số tiền trả thưởng cho khách</b></td>						   
						   <td class="align-c"><b>Ghi chú</b></td>	
							
					</tr>
					<tr>
						   <td class="align-c"><b>(1)</b></td>
						   <td class="align-c"><b>(2)</b></td>
						   <td class="align-c"><b>(3)</b></td>
						   
													
					</tr>
					<xsl:for-each select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/BKDoanhThu/ChiTietDoanhThu">								
								<tr>
									
									<td class="align-c"><xsl:value-of select="soBanMay"/></td>								
																	
									<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTien)"/></td>
									<td class="align-l"><xsl:value-of select="ghiChu"/></td>		
								 	
								</tr>
					</xsl:for-each>
					<tr>
					<td class="align-c"><b>Tổng cộng</b></td>
					<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/BKDoanhThu/tongCong)"/> </b></td>
					<td/>
					</tr>
					<tr>
					<td class="align-c"><b>Đối chiếu mức chênh lệch</b></td>
					<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_TT146/PLPhieuTHDoanhThu/BKDoanhThu/doiChieuChenhLech)"/> </b></td>
					<td/>
					</tr>
													 
			</table>
		</div>	
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<div class="ghichu">   
					<xsl:call-template name="tkhaiFooter_PL01_TT146"/>
					</div>
					
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
		
	</xsl:template>		
</xsl:stylesheet>