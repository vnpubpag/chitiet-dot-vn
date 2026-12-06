<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
        <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK_"/>
                </div>
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-01ATNDN">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        
	
        <div class="header_div">			
            <table class="tb_header">						
                <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
                </tr>
                <tr>
                    <td class="align-c">       
                        [<xsl:if test="$tkchinh/dnQuiMoVuaVaNho = 'true' "> X </xsl:if>]  Doanh nghiệp có quy mô nhỏ và vừa
                    </td>
                </tr>
                <tr>
                    <td class="align-c">
                        [<xsl:if test="$tkchinh/dnCoCSoHToanPThuoc = 'true' "> X </xsl:if>]  Doanh nghiệp có cơ sở sản xuất hạch toán phụ thuộc
                    </td>
                </tr>	
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[05] Mã số thuế: </b>
                                    <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                                </td>
                                <td colspan="2">
                                    <b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                                </td>
                                <td>
                                    <b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                                </td>
                                <td>
                                    <b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[12] Tên đại lý thuế (nếu có): </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[13] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[12] Tên đại lý thuế (nếu có): </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[13] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[14]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[15]</b> Quận/Huyện: 
                                    </td>
                                    <td colspan="2">
                                        <b>[16] </b>Tỉnh/Thành phố: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[17]</b> Điện thoại: 
                                    </td>
                                    <td>
                                        <b>[18]</b> Fax: 
                                    </td>
                                    <td>
                                        <b>[19]</b> E-mail: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[20] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
                                    <td colspan="2"> Ngày:
                                    </td>
                                </tr>
                            </xsl:if>
                        </table>
                    </td>
                </tr>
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
		 <xsl:call-template name="tkhaiHeader-01ATNDN">
		<xsl:with-param name="mauTKhai" select="'01B/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Dành cho người nộp thuế khai theo tỷ lệ thu nhập chịu thuế trên doanh thu)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
		   <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c" colspan="2"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã chỉ tiêu</b></td>
						   <td class="align-c"><b>Số tiền</b></td>
						 </tr>
						 <tr>
						   <td class="align-c" colspan="2">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						 </tr>
						  <tr>
							<td class="align-c"><b>1</b></td>
							<td/>
							<td class="align-l">Doanh thu phát sinh trong kỳ</td>
							<td class="align-c">[21]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
						  </tr> 
						  <tr>
            			    <td/>
							<td class="align-c"><b>a</b></td>
							<td class="align-l">Doanh thu theo thuế suất không ưu đãi:</td>
							<td class="align-c">[22]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
						  </tr>
					     <tr>
            			    <td rowspan="3"/>
            			    <td rowspan="3"/>
							<td class="align-l">Doanh thu theo thuế suất không ưu đãi: 20% </td>
							<td class="align-c">[22a]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22a)"/></td>
   						  </tr>						  
					     <tr>
            				<td class="align-l">Doanh thu theo thuế suất không ưu đãi: 22% </td>
							<td class="align-c">[22b]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22b)"/></td>
						  </tr>						  
					    <tr>
							<td class="align-l">Doanh thu theo thuế suất không ưu đãi khác</td>
							<td class="align-c">[22c]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22c)"/></td>
						  </tr>						  
						  <tr>
						    <td/>
							<td class="align-c"><b>b</b></td>
							<td class="align-l">Doanh thu của hoạt động được ưu đãi về thuế suất</td>
							<td class="align-c">[23]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
						  </tr>      
						  <tr>
							<td class="align-c"><b>2</b></td>
							<td/>
							<td class="align-l">Tỷ lệ thu nhập chịu thuế trên doanh thu (%)</td>
							<td class="align-c">[24]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
						  </tr>     
						   <tr>
							<td class="align-c"><b>3</b></td>
							<td/>
							<td class="align-l">Thuế suất </td>
							<td class="align-c">[25]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
						  </tr>
						  <tr>
							<td rowspan="3"/>
							<td rowspan="3"><b>a</b></td>
							<td class="align-l">Thuế suất không ưu đãi: 20%</td>
							<td class="align-c">[25a]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25a)"/></td>
						  </tr>
  						  <tr>
							<td class="align-l">Thuế suất không ưu đãi: 22%</td>
							<td class="align-c">[25b]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25b)"/></td>
						  </tr>
						  <tr>
							<td class="align-l">Thuế suất không ưu đãi khác (%):</td>
							<td class="align-c">[25c]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25c)"/></td>
						  </tr>
						  <tr>
						    <td/>
							<td class="align-c"><b>b</b></td>
							<td class="align-l">Thuế suất ưu đãi (%) </td>
							<td class="align-c">[26]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
						  </tr>      
						  <tr>
           					<td class="align-c"><b>4</b></td>
           					<td/>
							<td class="align-l">Thuế thu nhập doanh nghiệp (TNDN) phát sinh trong kỳ ([27]= [28]+[29])</td>
							<td class="align-c">[27]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
						  </tr>
						  <tr>
						    <td/>
							<td class="align-c"><b>a</b></td>
							<td class="align-l">Thuế TNDN của hoạt động không ưu đãi  ([28]=[22a]x[24] x [25a]+[22b]x[24] x [25b]+[22c]x[24] x [25c])</td>
							<td class="align-c">[28]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct28)"/></td>
						  </tr>
						  <tr>
						    <td/>
							<td class="align-c"><b>b</b></td>
							<td class="align-l">Thuế TNDN của hoạt động được ưu đãi về thuế suất ([29]= [23]x[24]x[26])</td>
							<td class="align-c">[29]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct29)"/></td>
						  </tr>
						  <tr>
							<td class="align-c"><b>5</b></td>
							<td/>
							<td class="align-l">Thuế thu nhập doanh nghiệp dự kiến miễn, giảm</td>
							<td class="align-c">[30]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30)"/></td>
						  </tr>
						  <tr>
						    <td/>
							<td class="align-c"><b>a</b></td>
							<td class="align-l">Trong đó: + số thuế TNDN được miễn, giảm theo Hiệp định</td>
							<td class="align-c">[30a]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30a)"/></td>
						  </tr>
						  <tr>
						    <td/>
							<td class="align-c"><b>b</b></td>
							<td class="align-l"> + Miễn, giảm khác ngoài Luật Thuế TNDN (nếu có)</td>
							<td class="align-c">[30b]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct30b)"/></td>
						  </tr>						  
						  <tr>
							<td class="align-c"><b>6</b></td>
							<td/>
							<td class="align-l">Thuế TNDN phải nộp trong kỳ ([31]= [27]–[30])</td>
							<td class="align-c">[31]</td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct31)"/></td>
						  </tr>
 			 </table>
 			 <div/>
 				<div class="align-l">[32] Đối tượng được gia hạn   [<xsl:if test="$tkchinh/ct32 = 'true'"> x </xsl:if>]</div>	 
 				<div class="align-l">[32a] Trường hợp được gia hạn nộp thuế TNDN theo: <xsl:value-of select="$tkchinh/ct32a"/></div>	 
 				<div class="align-l">[32b] Thời hạn được gia hạn: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ct32b, 'dd/mm/yyyy')"/></div>	 
 				<div class="align-l">[32c] Số thuế TNDN được gia hạn : <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32c)"/></div>	 
 				<div class="align-l">[32d] Số thuế TNDN không được gia hạn: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ct32d)"/></div>	  				
		 </div>		
      </div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/>
		<div class="ghichu">
		<div><i><u><b>Ghi chú:</b></u> - TNDN: Thu nhập doanh nghiệp </i></div><br/>
		</div>
		<br/>
		<div class="align-l">
		   <b><i><u>Hộ trợ hạch toán MLNSNN</u></i></b>
		   <br/>
		     Hạch toán chỉ tiêu [31] vào mục 1050 tiểu mục <xsl:value-of select="$tkchinh/tieuMucHachToan"/>
		</div>	
 <div id="sigDiv"/>
</td>
</tr>
</table>
	</xsl:template>		
</xsl:stylesheet>