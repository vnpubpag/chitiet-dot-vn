<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc-04-1-gtgt">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="mauSo"/>
        <div class="header_div">			
            <table class="tb_header">
                <tr>
                    <td class="align-c" colspan="3">
                        <b>PHỤ LỤC</b>
                    </td>
					<td style="width:17% ; vertical-align: top;" rowSpan="3" align="top">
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
                    <td class="bketitle" colspan="3">
                        <b>BẢNG KÊ KHAI ĐIỀU CHỈNH THUẾ GTGT ĐƯỢC KHẤU TRỪ NĂM <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_4B_GTGT/namKTru"/></b>
                    </td>
                </tr>
                <tr>
                    <td class="align-c" colspan="3">
                        <i>(Kèm theo tờ khai thuế <xsl:value-of select="$tKhai"/> 
                            mẫu số <xsl:value-of select="$mauSo"/>   ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'dd')"/> tháng  <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayLapTKhai,'yyyy')"/>)</i>
                    </td>
                </tr>            
                <tr>
                    <td colspan="3">
                        <br/>
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[02] Tên người nộp thuế:</b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td class="align-l">[03] Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có):</b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có):</b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế </td>
                    </tr>
                </xsl:if>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
				
		<!-- Phụ lục 01-4B/GTGT -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_4B_GTGT">	
		<xsl:variable name="pl04b" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_4B_GTGT"/>
			<xsl:call-template name="tkhaiHeader-pluc-04-1-gtgt">
		<xsl:with-param name="mauTKhai" select="'01-4B/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
        <xsl:with-param name="tenPL" select="'BẢNG KÊ KHAI ĐIỀU CHỈNH THUẾ GTGT ĐẦU VÀO PHÂN BỔ  ĐƯỢC KHẤU TRỪ NĂM '"/> 
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai thuế GTGT mẫu số 01/GTGT)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
		     	<div class="donvitien"> <i>Đơn vị tiền: đồng Việt Nam</i></div>
				
<div class="ghichu">
		     	 <div style="width:50% ;float:left;"><b>A. Thuế GTGT của HHDV mua vào trong kỳ:  </b></div>
		     	   <div class="pl_04a_gtgt_HHDV_DV"><b><xsl:value-of select="ihtkk:formatNumber($pl04b/ThueGTGTCuaHHDVMVaoTKy/thueGTGTMVao)"/></b> <b> đồng</b></div>
		     	   </div>
		     	   
		<div class="ghichu">		     	   
			      <div class="align-l"><i>Trong đó: </i></div>
</div>			      
	<div class="pl_04a_gtgt">		      
			            <table class="pl_04a_gtgt_table">							
							 <tr>
								<td class="align-l"><i>- Thuế GTGT của HHDV mua vào dùng riêng cho SXKD chịu thuế GTGT và sử dụng cho các hoạt động cung cấp HHDV không kê khai, nộp thuế GTGT đủ điều kiện khấu trừ:</i></td>
								<td class="align-r"> <xsl:value-of select="ihtkk:formatNumber($pl04b/ThueGTGTCuaHHDVMVaoTKy/thueGTGTCThueDuDKKT)"/> </td>
							</tr>
							<tr>
								<td class="align-l"><i>- Thuế GTGT của HHDV mua vào không đủ điều kiện khấu trừ:</i></td>
								<td class="align-r"> <xsl:value-of select="ihtkk:formatNumber($pl04b/ThueGTGTCuaHHDVMVaoTKy/thueGTGTKhongDuDKKT)"/> </td>
							</tr>
							<tr>
                                <td class="align-l"><i>- Thuế GTGT của HHDV mua vào dùng chung cho SXKD HHDV chịu thuế và  không chịu thuế đủ điều kiện khấu trừ:</i></td>
								<td class="align-r"> <xsl:value-of select="ihtkk:formatNumber($pl04b/ThueGTGTCuaHHDVMVaoTKy/thueGTGTDungChungDuDKKT)"/> </td>
							</tr>
						</table>
</div>							
					<div class="ghichu">	
						<div class="align-l"><b>B. Điều chỉnh thuế GTGT đầu vào được khấu trừ theo tỷ lệ phân bổ của năm:</b></div>
						</div>
						<table class="tkhai_table">
							<tr>
							   <td class="align-c"><b>STT</b></td>
							   <td class="align-c"><b>Chỉ tiêu</b></td>
							   <td class="align-c"><b>Số tiền</b></td>
							</tr>
                             <tr>
                              <td class="align-c">1</td>
                              <td class="align-l">Tổng doanh thu hàng hoá, dịch vụ bán ra trong năm (1)</td>
                              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl04b/DChinhThueGTGTDVaoKTruTheoTyLe/tongDThuBRa)"/></td>
                            </tr>
                             <tr>
                              <td class="align-c">2</td>
                              <td class="align-l">Doanh thu hàng hoá, dịch vụ bán ra chịu thuế (2)</td>
                              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl04b/DChinhThueGTGTDVaoKTruTheoTyLe/dThuBRaChiuThue)"/></td>
                            </tr>
                            <tr>
                              <td class="align-c">3</td>
                              <td class="align-l">Tỷ lệ % doanh thu  HHDV bán ra chịu thuế trên tổng doanh thu của năm (3) = (2)/(1)</td>
                              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl04b/DChinhThueGTGTDVaoKTruTheoTyLe/tyLeDThu)"/></td>
                            </tr>
                            <tr>
                              <td class="align-c">4</td>
                              <td class="align-l">Tổng thuế GTGT của HHDV mua vào cần phân bổ trong năm (4)</td>
                              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl04b/DChinhThueGTGTDVaoKTruTheoTyLe/thueGTGTMVaoPBo)"/></td>
                            </tr>
                            <tr>
                              <td class="align-c">5</td>
                              <td class="align-l">Thuế GTGT đầu vào được khấu trừ trong năm (5) = (4) x (3)</td>
                              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl04b/DChinhThueGTGTDVaoKTruTheoTyLe/thueGTGTMVaoKTru)"/></td>
                            </tr>                            
                            <tr>
                              <td class="align-c">6</td>
                              <td class="align-l">Thuế GTGT đầu vào đã kê khai khấu trừ trong năm (6)</td>
                              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl04b/DChinhThueGTGTDVaoKTruTheoTyLe/thueGTGTDVaoDaKKKT)"/></td>
                            </tr>                            
                            <tr>
                              <td class="align-c">7</td>
                              <td class="align-l">Điều chỉnh tăng (+), giảm (-) thuế GTGT đầu vào được khấu trừ trong năm (7) = (5) - (6) </td>
                              <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl04b/DChinhThueGTGTDVaoKTruTheoTyLe/dieuChinhThueGTGT)"/></td>
                            </tr>                            
					</table>  
		      </div>
			</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  			
			<xsl:call-template name="tkhaiFooter"/>	
	<div class="ghichu">
		<div><i><u>Ghi chú: </u></i></div><br/>
		<div><i>- GTGT: giá trị gia tăng</i></div>
		<div><i>- HHDV: hàng hoá dịch vụ; SXKD: sản xuất kinh doanh.</i></div>
</div>
<div id="sigDiv"/>
</td>
</tr>
</table>
	</xsl:if>				
		<!-- Kết thúc PL 01-4B/GTGT -->
		
    	</xsl:template>		
</xsl:stylesheet>